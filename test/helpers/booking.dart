import 'package:medical_appointment_app/features/booking/data/booking_models.dart';

String isoAt(String date, String time) => '${date}T$time:00+03:30';

Map<String, Object?> slotJson(String date, String time) => {
      'date': date,
      'starts_at': isoAt(date, time),
      'ends_at': isoAt(date, time.replaceFirst(RegExp(r'\d\d$'), '30')),
      'duration_minutes': 30,
    };

Slot slotOf(String date, String time) => Slot.fromJson(slotJson(date, time));

Map<String, Object?> appointmentJson({
  int id = 10,
  String status = 'pending',
  DateTime? holdExpiresAt,
  String startsAt = '2026-12-05|09:00',
  bool withDoctor = false,
}) =>
    {
      'id': id,
      'status': status,
      'starts_at': isoAt(startsAt.split('|')[0], startsAt.split('|')[1]),
      'ends_at': isoAt(startsAt.split('|')[0], startsAt.split('|')[1].replaceFirst(RegExp(r'\d\d$'), '30')),
      'hold_expires_at': status == 'pending' ? holdExpiresAt?.toUtc().toIso8601String() : null,
      'cancelled_at': null,
      if (withDoctor)
        'doctor': {'id': 1, 'name': 'دکتر نمونه', 'specialty': 'قلب', 'clinic_name': null},
    };
