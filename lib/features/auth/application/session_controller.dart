import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/network/auth_events.dart';
import '../../../core/storage/token_storage.dart';
import '../data/auth_api.dart';
import '../data/auth_models.dart';

part 'session_controller.freezed.dart';

@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.loading() = SessionLoading;
  const factory SessionState.signedOut() = SignedOut;
  const factory SessionState.signedIn(AppUser user) = SignedIn;

  /// token داریم ولی `/auth/me` جواب نداد؛ کاربر بیرون انداخته نمی‌شود.
  const factory SessionState.restoreFailed(String message) = RestoreFailed;
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    final sub = ref.watch(authEventsProvider).onUnauthorized.listen((_) {
      state = const SessionState.signedOut();
    });
    ref.onDispose(sub.cancel);
    Future.microtask(restore);
    return const SessionState.loading();
  }

  Future<void> restore() async {
    if (!ref.mounted) return;
    state = const SessionState.loading();
    final token = await ref.read(tokenStorageProvider).read();
    if (!ref.mounted) return;
    if (token == null) {
      state = const SessionState.signedOut();
      return;
    }
    try {
      final user = await ref.read(authApiProvider).me();
      if (ref.mounted) state = SessionState.signedIn(user);
    } on ApiFailure catch (f) {
      if (!ref.mounted) return;
      state = f is UnauthorizedFailure
          ? const SessionState.signedOut()
          : SessionState.restoreFailed(f.message);
    }
  }

  Future<void> signIn(LoginResult result) async {
    await ref.read(tokenStorageProvider).write(result.token);
    state = SessionState.signedIn(result.user);
  }

  void profileSaved({required String name, required bool completed}) {
    if (state case SignedIn(:final user)) {
      state = SessionState.signedIn(
        user.copyWith(name: name, profileCompleted: completed),
      );
    }
  }

  Future<void> signOut() async {
    try {
      await ref.read(authApiProvider).logout();
    } on ApiFailure {
      // خروج محلی حتی بدون شبکه انجام می‌شود
    }
    await ref.read(tokenStorageProvider).clear();
    state = const SessionState.signedOut();
  }
}

final sessionProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);
