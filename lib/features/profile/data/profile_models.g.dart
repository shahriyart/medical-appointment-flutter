// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileUpdate _$ProfileUpdateFromJson(Map<String, dynamic> json) =>
    _ProfileUpdate(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      birthDate: json['birth_date'] as String?,
      gender: json['gender'] as String?,
      nationalCode: json['national_code'] as String?,
    );

Map<String, dynamic> _$ProfileUpdateToJson(_ProfileUpdate instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'birth_date': ?instance.birthDate,
      'gender': ?instance.gender,
      'national_code': ?instance.nationalCode,
    };

_PatientProfile _$PatientProfileFromJson(Map<String, dynamic> json) =>
    _PatientProfile(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      phone: json['phone'] as String,
      birthDate: json['birth_date'] as String?,
      gender: json['gender'] as String?,
      hasNationalCode: json['has_national_code'] as bool,
      profileCompleted: json['profile_completed'] as bool,
    );

Map<String, dynamic> _$PatientProfileToJson(_PatientProfile instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
      'birth_date': instance.birthDate,
      'gender': instance.gender,
      'has_national_code': instance.hasNationalCode,
      'profile_completed': instance.profileCompleted,
    };
