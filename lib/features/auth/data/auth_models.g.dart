// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  phone: json['phone'] as String,
  role: json['role'] as String,
  profileCompleted: json['profile_completed'] as bool,
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'role': instance.role,
  'profile_completed': instance.profileCompleted,
};

_OtpSendResult _$OtpSendResultFromJson(Map<String, dynamic> json) =>
    _OtpSendResult(
      expiresIn: (json['expires_in'] as num).toInt(),
      resendIn: (json['resend_in'] as num).toInt(),
    );

Map<String, dynamic> _$OtpSendResultToJson(_OtpSendResult instance) =>
    <String, dynamic>{
      'expires_in': instance.expiresIn,
      'resend_in': instance.resendIn,
    };

_LoginResult _$LoginResultFromJson(Map<String, dynamic> json) => _LoginResult(
  token: json['token'] as String,
  user: AppUser.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LoginResultToJson(_LoginResult instance) =>
    <String, dynamic>{'token': instance.token, 'user': instance.user};
