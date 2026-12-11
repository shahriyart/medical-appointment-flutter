import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/core/utils/digits.dart';
import 'package:medical_appointment_app/core/utils/formatters.dart';
import 'package:medical_appointment_app/core/utils/local_time.dart';
import 'package:medical_appointment_app/features/booking/data/booking_api.dart';
import 'package:medical_appointment_app/core/utils/jalali_dates.dart';
import 'package:shamsi_date/shamsi_date.dart';

void main() {
  test('converts Persian and Arabic digits', () {
    expect(toEnglishDigits('۰۱۲۳۴۵۶۷۸۹ ٠١٢٣٤٥٦٧٨٩'), '0123456789 0123456789');
  });

  test('normalizes every phone format the server accepts', () {
    for (final input in [
      '09123456789', '9123456789', '+989123456789', '00989123456789',
      '989123456789', '0912 345 6789', '۰۹۱۲۳۴۵۶۷۸۹', '٠٩١٢٣٤٥٦٧٨٩',
    ]) {
      expect(normalizePhone(input), '09123456789', reason: input);
    }
    expect(normalizePhone('02112345678'), isNull);
    expect(normalizePhone('0912'), isNull);
  });

  test('converts birth dates both ways', () {
    expect(jalaliToApiDate(Jalali(1369, 2, 30)), '1990-05-20');
    final j = apiDateToJalali('1990-05-20');
    expect([j.year, j.month, j.day], [1369, 2, 30]);
    expect(formatJalali(j), '۳۰ اردیبهشت ۱۳۶۹');
  });

  test('applies the server birth date limits', () {
    final now = DateTime.utc(2026, 12, 5, 12);
    expect(isValidBirthDate(Jalali(1369, 2, 30), now), isTrue);
    expect(isValidBirthDate(Gregorian(2026, 12, 5).toJalali(), now), isFalse);
    expect(isValidBirthDate(Gregorian(1900, 1, 1).toJalali(), now), isFalse);
  });

  test('formats rial amounts', () {
    expect(formatRial(500000), '۵۰۰٬۰۰۰ ریال');
    expect(formatRial(1500), '۱٬۵۰۰ ریال');
    expect(formatRial(0), '۰ ریال');
  });

  test('reads clinic-local date and time from the API string', () {
    const iso = '2026-12-05T09:30:00+03:30';
    expect(localDateOf(iso), '2026-12-05');
    expect(localTimeOf(iso), '09:30');
    expect(localTimeOf('garbage'), '');
    expect(weekdayName('2026-12-05'), 'شنبه');
    expect(weekdayName('2026-12-09'), 'چهارشنبه');
    expect(apiDateOf(DateTime(2026, 1, 5)), '2026-01-05');
  });

  test('idempotency keys satisfy the server rule and differ', () {
    final a = newIdempotencyKey();
    expect(a, matches(RegExp(r'^[A-Za-z0-9_-]{8,64}$')));
    expect(a, isNot(newIdempotencyKey()));
  });
}
