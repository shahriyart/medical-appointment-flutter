// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Doctor _$DoctorFromJson(Map<String, dynamic> json) => _Doctor(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String?,
  specialty: json['specialty'] as String,
  clinicName: json['clinic_name'] as String?,
  clinicAddress: json['clinic_address'] as String?,
  consultationFee: (json['consultation_fee'] as num?)?.toInt(),
  bio: json['bio'] as String?,
  photoUrl: json['photo_url'] as String?,
);

Map<String, dynamic> _$DoctorToJson(_Doctor instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'specialty': instance.specialty,
  'clinic_name': instance.clinicName,
  'clinic_address': instance.clinicAddress,
  'consultation_fee': instance.consultationFee,
  'bio': instance.bio,
  'photo_url': instance.photoUrl,
};
