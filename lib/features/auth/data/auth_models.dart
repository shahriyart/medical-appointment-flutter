import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const AppUser._();

  const factory AppUser({
    required int id,
    required String name,
    required String phone,
    required String role,
    required bool profileCompleted,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  /// endpoint تکمیل پروفایل فقط برای بیمار است (بقیه 403 می‌گیرند).
  bool get needsProfile => role == 'patient' && !profileCompleted;
}

@freezed
abstract class OtpSendResult with _$OtpSendResult {
  const factory OtpSendResult({
    required int expiresIn,
    required int resendIn,
  }) = _OtpSendResult;

  factory OtpSendResult.fromJson(Map<String, dynamic> json) =>
      _$OtpSendResultFromJson(json);
}

@freezed
abstract class LoginResult with _$LoginResult {
  const factory LoginResult({
    required String token,
    required AppUser user,
  }) = _LoginResult;

  factory LoginResult.fromJson(Map<String, dynamic> json) =>
      _$LoginResultFromJson(json);
}
