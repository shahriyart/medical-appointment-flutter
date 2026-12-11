// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Slot _$SlotFromJson(Map<String, dynamic> json) => _Slot(
  date: json['date'] as String,
  startsAt: json['starts_at'] as String,
  endsAt: json['ends_at'] as String,
  durationMinutes: (json['duration_minutes'] as num).toInt(),
);

Map<String, dynamic> _$SlotToJson(_Slot instance) => <String, dynamic>{
  'date': instance.date,
  'starts_at': instance.startsAt,
  'ends_at': instance.endsAt,
  'duration_minutes': instance.durationMinutes,
};

_Appointment _$AppointmentFromJson(Map<String, dynamic> json) => _Appointment(
  id: (json['id'] as num).toInt(),
  status: json['status'] as String,
  startsAt: json['starts_at'] as String,
  endsAt: json['ends_at'] as String,
  holdExpiresAt: json['hold_expires_at'] == null
      ? null
      : DateTime.parse(json['hold_expires_at'] as String),
  cancelledAt: json['cancelled_at'] == null
      ? null
      : DateTime.parse(json['cancelled_at'] as String),
  doctor: json['doctor'] == null
      ? null
      : AppointmentDoctor.fromJson(json['doctor'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AppointmentToJson(_Appointment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'hold_expires_at': instance.holdExpiresAt?.toIso8601String(),
      'cancelled_at': instance.cancelledAt?.toIso8601String(),
      'doctor': instance.doctor,
    };

_AppointmentDoctor _$AppointmentDoctorFromJson(Map<String, dynamic> json) =>
    _AppointmentDoctor(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      specialty: json['specialty'] as String?,
      clinicName: json['clinic_name'] as String?,
    );

Map<String, dynamic> _$AppointmentDoctorToJson(_AppointmentDoctor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'specialty': instance.specialty,
      'clinic_name': instance.clinicName,
    };
