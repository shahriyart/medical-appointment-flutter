import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/clock.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/utils/local_time.dart';
import '../data/booking_api.dart';
import '../data/booking_models.dart';

part 'booking_controller.freezed.dart';

/// بازه‌ی اسلات‌ها: امروز تا ۱۳ روز بعد (۱۴ روز؛ سقف سرور ۳۱ روز است)
const slotsWindowDays = 14;

/// خطاهایی که یعنی فهرست اسلات‌ها کهنه شده
const _staleSlotCodes = {'SLOT_ALREADY_TAKEN', 'INVALID_SLOT', 'SLOT_TOO_SOON'};

final slotsProvider = FutureProvider.autoDispose.family<List<Slot>, int>((ref, doctorId) {
  final now = ref.read(clockProvider)();
  final to = DateTime(now.year, now.month, now.day + slotsWindowDays - 1);
  return ref
      .watch(bookingApiProvider)
      .slots(doctorId, from: apiDateOf(now), to: apiDateOf(to));
});

@freezed
abstract class ActiveBooking with _$ActiveBooking {
  const factory ActiveBooking({
    required Appointment appointment,
    required int doctorId,
    required String doctorName,
    String? specialty,
  }) = _ActiveBooking;
}

@freezed
abstract class BookingState with _$BookingState {
  const BookingState._();

  const factory BookingState({
    ActiveBooking? active,
    @Default(false) bool busy,
    String? error,
    /// سرور گفته مهلت hold تمام شده (`HOLD_EXPIRED`)
    @Default(false) bool holdExpired,
  }) = _BookingState;

  bool get confirmed => active?.appointment.status == 'confirmed';
}

class BookingController extends Notifier<BookingState> {
  /// کلید هر (پزشک، زمان): اگر پاسخ hold گم شود (timeout)، تلاش دوباره همان کلید را
  /// می‌فرستد و سرور همان hold را برمی‌گرداند، نه hold دوم.
  final _keys = <String, String>{};

  @override
  BookingState build() => const BookingState();

  Future<bool> hold({
    required int doctorId,
    required String doctorName,
    String? specialty,
    required Slot slot,
  }) async {
    if (state.busy) return false;
    state = const BookingState(busy: true);
    final keyId = '$doctorId|${slot.startsAt}';
    final key = _keys.putIfAbsent(keyId, newIdempotencyKey);
    try {
      final appointment = await ref.read(bookingApiProvider).hold(
            doctorId: doctorId,
            startsAt: slot.startsAt,
            idempotencyKey: key,
          );
      _keys.remove(keyId);
      if (!ref.mounted) return false;
      state = BookingState(
        active: ActiveBooking(
          appointment: appointment,
          doctorId: doctorId,
          doctorName: doctorName,
          specialty: specialty,
        ),
      );
      return true;
    } on ApiFailure catch (f) {
      if (!ref.mounted) return false;
      // پاسخ قطعی سرور: کلید دیگر لازم نیست. خطای شبکه نامشخص است؛ کلید می‌ماند.
      if (f is! NetworkFailure) _keys.remove(keyId);
      if (f case ServerFailure(:final code) when _staleSlotCodes.contains(code)) {
        ref.invalidate(slotsProvider(doctorId));
      }
      state = BookingState(error: f.message);
      return false;
    }
  }

  Future<void> confirm() => _act((api, id) => api.confirm(id));

  /// انصراف از رزرو موقت؛ بعد از موفقیت [active] پاک می‌شود.
  Future<bool> cancelHold() async {
    final ok = await _act((api, id) => api.cancel(id));
    if (ok && ref.mounted) {
      final doctorId = state.active?.doctorId;
      state = const BookingState();
      if (doctorId != null) ref.invalidate(slotsProvider(doctorId));
    }
    return ok;
  }

  Future<bool> _act(Future<Appointment> Function(BookingApi, int) call) async {
    final active = state.active;
    if (active == null || state.busy) return false;
    state = state.copyWith(busy: true, error: null);
    try {
      final updated = await call(ref.read(bookingApiProvider), active.appointment.id);
      if (!ref.mounted) return false;
      state = state.copyWith(
        busy: false,
        active: active.copyWith(appointment: updated),
      );
      return true;
    } on ApiFailure catch (f) {
      if (!ref.mounted) return false;
      state = state.copyWith(
        busy: false,
        error: f.message,
        holdExpired: f is ServerFailure && f.code == 'HOLD_EXPIRED',
      );
      return false;
    }
  }

  /// ادامه‌ی یک hold که از «نوبت‌های من» باز شده (مثلاً بعد از بستن اپ).
  void resume(Appointment appointment) {
    final doctor = appointment.doctor;
    state = BookingState(
      active: ActiveBooking(
        appointment: appointment,
        doctorId: doctor?.id ?? 0,
        doctorName: doctor?.displayName ?? 'پزشک',
        specialty: doctor?.specialty,
      ),
    );
  }

  void clearError() {
    if (state.error != null) state = state.copyWith(error: null);
  }

  void clear() => state = const BookingState();
}

/// autoDispose نیست: hold باید بین صفحه‌ی اسلات و صفحه‌ی تأیید بماند.
final bookingProvider =
    NotifierProvider<BookingController, BookingState>(BookingController.new);
