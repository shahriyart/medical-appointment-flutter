import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_failure.dart';
import '../../auth/application/session_controller.dart';
import '../data/profile_api.dart';
import '../data/profile_models.dart';

part 'profile_controller.freezed.dart';

@freezed
abstract class ProfileFormState with _$ProfileFormState {
  const factory ProfileFormState({
    @Default(false) bool busy,
    String? error,
    @Default(<String, List<String>>{}) Map<String, List<String>> fieldErrors,
  }) = _ProfileFormState;
}

class ProfileController extends Notifier<ProfileFormState> {
  @override
  ProfileFormState build() => const ProfileFormState();

  Future<void> save(ProfileUpdate update) async {
    if (state.busy) return;
    state = const ProfileFormState(busy: true);
    try {
      final profile = await ref.read(profileApiProvider).update(update);
      if (!ref.mounted) return;
      state = const ProfileFormState();
      ref.read(sessionProvider.notifier).profileSaved(
            name: '${profile.firstName} ${profile.lastName}',
            completed: profile.profileCompleted,
          );
    } on ApiFailure catch (f) {
      if (!ref.mounted) return;
      state = f is ValidationFailure
          ? ProfileFormState(fieldErrors: f.errors)
          : ProfileFormState(error: f.message);
    }
  }
}

final profileFormProvider =
    NotifierProvider.autoDispose<ProfileController, ProfileFormState>(
  ProfileController.new,
);
