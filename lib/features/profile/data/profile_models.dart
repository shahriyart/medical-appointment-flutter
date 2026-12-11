import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_models.freezed.dart';
part 'profile_models.g.dart';

/// فیلدهای null ارسال نمی‌شوند: در API «نبودن فیلد» یعنی بدون تغییر
/// و `null` صریح یعنی پاک کردن.
@freezed
abstract class ProfileUpdate with _$ProfileUpdate {
  const factory ProfileUpdate({
    required String firstName,
    required String lastName,
    @JsonKey(includeIfNull: false) String? birthDate,
    @JsonKey(includeIfNull: false) String? gender,
    @JsonKey(includeIfNull: false) String? nationalCode,
  }) = _ProfileUpdate;

  factory ProfileUpdate.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateFromJson(json);
}

@freezed
abstract class PatientProfile with _$PatientProfile {
  const factory PatientProfile({
    required String firstName,
    required String lastName,
    required String phone,
    String? birthDate,
    String? gender,
    required bool hasNationalCode,
    required bool profileCompleted,
  }) = _PatientProfile;

  factory PatientProfile.fromJson(Map<String, dynamic> json) =>
      _$PatientProfileFromJson(json);
}
