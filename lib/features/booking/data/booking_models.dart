import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_models.freezed.dart';
part 'booking_models.g.dart';

@freezed
abstract class Slot with _$Slot {
  const factory Slot({
    /// تاریخ میلادی به وقت کلینیک
    required String date,

    /// همان رشته‌ی سرور؛ بدون تغییر به `hold` فرستاده می‌شود
    required String startsAt,
    required String endsAt,
    required int durationMinutes,
  }) = _Slot;

  factory Slot.fromJson(Map<String, dynamic> json) => _$SlotFromJson(json);
}

@freezed
abstract class Appointment with _$Appointment {
  const factory Appointment({
    required int id,

    /// pending | confirmed | cancelled | completed | no_show
    required String status,
    required String startsAt,
    required String endsAt,

    /// فقط در pending
    DateTime? holdExpiresAt,
    DateTime? cancelledAt,

    /// فقط در `GET /appointments/mine`
    AppointmentDoctor? doctor,
  }) = _Appointment;

  factory Appointment.fromJson(Map<String, dynamic> json) =>
      _$AppointmentFromJson(json);
}

@freezed
abstract class AppointmentDoctor with _$AppointmentDoctor {
  const AppointmentDoctor._();

  const factory AppointmentDoctor({
    required int id,
    String? name,
    String? specialty,
    String? clinicName,
  }) = _AppointmentDoctor;

  factory AppointmentDoctor.fromJson(Map<String, dynamic> json) =>
      _$AppointmentDoctorFromJson(json);

  String get displayName =>
      (name?.trim().isNotEmpty ?? false) ? name!.trim() : 'پزشک';
}

@freezed
abstract class AppointmentPage with _$AppointmentPage {
  const factory AppointmentPage({
    required List<Appointment> items,
    required int currentPage,
    required int lastPage,
  }) = _AppointmentPage;
}
