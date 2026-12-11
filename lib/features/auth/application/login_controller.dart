import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/clock.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/utils/digits.dart';
import '../data/auth_api.dart';
import 'session_controller.dart';

part 'login_controller.freezed.dart';

const otpLength = 6;

enum LoginStep { phone, code }

@freezed
abstract class LoginState with _$LoginState {
  const LoginState._();

  const factory LoginState({
    @Default(LoginStep.phone) LoginStep step,
    @Default('') String phone,
    @Default(false) bool busy,
    String? error,
    /// ثانیه تا امکان ارسال دوباره
    @Default(0) int resendIn,
    /// ثانیه تا انقضای کد؛ null یعنی نامشخص
    int? expiresIn,
    /// ثانیه تا امکان تأیید دوباره (بعد از 429)
    @Default(0) int verifyBlockedIn,
  }) = _LoginState;

  bool get codeExpired => expiresIn == 0;
}

class LoginController extends Notifier<LoginState> {
  Timer? _timer;

  // زمان پایان ذخیره می‌شود، نه شمارنده؛ پس رفتن اپ به background شمارش را خراب نمی‌کند
  DateTime? _resendAt;
  DateTime? _expiresAt;
  DateTime? _verifyAt;
  String? _sentTo;

  @override
  LoginState build() {
    ref.onDispose(() => _timer?.cancel());
    return const LoginState();
  }

  DateTime _now() => ref.read(clockProvider)();

  DateTime _after(int seconds) => _now().add(Duration(seconds: seconds));

  int _left(DateTime? at) => at == null
      ? 0
      : max(0, (at.difference(_now()).inMilliseconds / 1000).ceil());

  void _tick() {
    state = state.copyWith(
      resendIn: _left(_resendAt),
      expiresIn: _expiresAt == null ? null : _left(_expiresAt),
      verifyBlockedIn: _left(_verifyAt),
    );
    final idle = state.resendIn == 0 &&
        (state.expiresIn ?? 0) == 0 &&
        state.verifyBlockedIn == 0;
    if (idle) {
      _timer?.cancel();
      _timer = null;
    }
  }

  void _startTimer() {
    _timer ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    _tick();
  }

  Future<void> sendCode(String input) async {
    if (state.busy) return;
    final phone = normalizePhone(input);
    if (phone == null) {
      state = state.copyWith(error: 'شماره موبایل معتبر نیست.');
      return;
    }
    // cooldown سرور برای هر شماره جداست
    if (phone == _sentTo && _left(_resendAt) > 0) {
      state = state.copyWith(step: LoginStep.code, phone: phone, error: null);
      return;
    }
    if (phone != _sentTo) {
      _sentTo = phone;
      _resendAt = _expiresAt = _verifyAt = null;
    }
    state = state.copyWith(busy: true, phone: phone, error: null);
    try {
      final result = await ref.read(authApiProvider).sendOtp(phone);
      if (!ref.mounted) return;
      _resendAt = _after(result.resendIn);
      _expiresAt = _after(result.expiresIn);
      state = state.copyWith(busy: false, step: LoginStep.code);
      _startTimer();
    } on ApiFailure catch (f) {
      if (!ref.mounted) return;
      if (f case RateLimitedFailure(:final retryAfter)) {
        _resendAt = _after(retryAfter);
        _startTimer();
      }
      state = state.copyWith(busy: false, error: f.message);
    }
  }

  Future<void> resend() async {
    if (_left(_resendAt) > 0) return;
    await sendCode(state.phone);
  }

  /// وقتی پیامک رسیده ولی پاسخ ارسال گم شده (timeout) یا cooldown فعال است.
  void enterExistingCode(String input) {
    final phone = normalizePhone(input);
    if (phone == null) {
      state = state.copyWith(error: 'شماره موبایل معتبر نیست.');
      return;
    }
    if (phone != _sentTo) {
      _sentTo = phone;
      _resendAt = _expiresAt = _verifyAt = null;
    }
    state = state.copyWith(
      step: LoginStep.code,
      phone: phone,
      error: null,
      resendIn: _left(_resendAt),
      expiresIn: _expiresAt == null ? null : _left(_expiresAt),
      verifyBlockedIn: _left(_verifyAt),
    );
  }

  void editPhone() => state = state.copyWith(step: LoginStep.phone, error: null);

  Future<void> verify(String input) async {
    if (state.busy || state.codeExpired || _left(_verifyAt) > 0) return;
    final code = toEnglishDigits(input).trim();
    if (!RegExp('^\\d{$otpLength}\$').hasMatch(code)) {
      state = state.copyWith(error: 'کد تأیید باید ۶ رقم باشد.');
      return;
    }
    state = state.copyWith(busy: true, error: null);
    try {
      final result = await ref.read(authApiProvider).verifyOtp(state.phone, code);
      if (!ref.mounted) return;
      await ref.read(sessionProvider.notifier).signIn(result);
      // از اینجا router صفحه را عوض می‌کند و این provider ممکن است dispose شود
    } on ApiFailure catch (f) {
      if (!ref.mounted) return;
      if (f case RateLimitedFailure(:final retryAfter)) {
        _verifyAt = _after(retryAfter);
        _startTimer();
      }
      state = state.copyWith(busy: false, error: f.message);
    }
  }
}

/// autoDispose: بعد از خروج از صفحه‌ی ورود، state و timer پاک می‌شوند.
final loginProvider = NotifierProvider.autoDispose<LoginController, LoginState>(
  LoginController.new,
);
