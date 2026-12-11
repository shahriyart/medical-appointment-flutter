import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/features/booking/application/booking_controller.dart';

import 'helpers/booking.dart';
import 'helpers/container.dart';
import 'helpers/fakes.dart';

final slot = slotOf('2026-12-05', '09:00');

ResponseBody taken() => json(
      {'code': 'SLOT_ALREADY_TAKEN', 'message': 'این نوبت قبلاً رزرو شده است.'},
      status: 409,
    );

void main() {
  test('hold sends the slot as-is with a valid Idempotency-Key', () async {
    final adapter = FakeAdapter(
      (_) => json({'data': appointmentJson(holdExpiresAt: DateTime.utc(2026, 12, 5, 6))}, status: 201),
    );
    final c = makeContainer(adapter, MemoryTokenStorage());

    final ok = await c.read(bookingProvider.notifier).hold(doctorId: 1, doctorName: 'دکتر نمونه', slot: slot);

    expect(ok, isTrue);
    final request = adapter.requests.single;
    expect(request.data, {'doctor_id': 1, 'starts_at': '2026-12-05T09:00:00+03:30'});
    expect(request.headers['Idempotency-Key'], matches(RegExp(r'^[A-Za-z0-9_-]{8,64}$')));
    final active = c.read(bookingProvider).active!;
    expect(active.doctorName, 'دکتر نمونه');
    expect(active.appointment.holdExpiresAt, DateTime.utc(2026, 12, 5, 6));
  });

  test('a retry after a network error reuses the same key', () async {
    var fail = true;
    final adapter = FakeAdapter((o) {
      if (fail) return offline(o);
      return json({'data': appointmentJson()}, status: 201);
    });
    final c = makeContainer(adapter, MemoryTokenStorage());
    final controller = c.read(bookingProvider.notifier);

    expect(await controller.hold(doctorId: 1, doctorName: 'x', slot: slot), isFalse);
    fail = false;
    expect(await controller.hold(doctorId: 1, doctorName: 'x', slot: slot), isTrue);

    final keys = adapter.requests.map((r) => r.headers['Idempotency-Key']).toList();
    expect(keys, hasLength(2));
    expect(keys[0], keys[1]);
  });

  test('a definitive failure drops the key and refreshes the slot list', () async {
    final adapter = FakeAdapter((o) => o.path == '/appointments/hold'
        ? taken()
        : json({'data': [slotJson('2026-12-05', '09:00')]}));
    final c = makeContainer(adapter, MemoryTokenStorage(), clock: () => DateTime(2026, 12, 5, 8));
    c.listen(slotsProvider(1), (_, _) {});
    await pumpEventQueue();

    expect(await c.read(bookingProvider.notifier).hold(doctorId: 1, doctorName: 'x', slot: slot), isFalse);
    await pumpEventQueue();
    await c.read(bookingProvider.notifier).hold(doctorId: 1, doctorName: 'x', slot: slot);

    expect(c.read(bookingProvider).error, 'این نوبت قبلاً رزرو شده است.');
    final slotRequests = adapter.requests.where((r) => r.path == '/doctors/1/slots').toList();
    expect(slotRequests.length, greaterThanOrEqualTo(2));
    expect(slotRequests.first.queryParameters, {'from': '2026-12-05', 'to': '2026-12-18'});
    final keys = adapter.requests.where((r) => r.path == '/appointments/hold').map((r) => r.headers['Idempotency-Key']).toList();
    expect(keys[0], isNot(keys[1]));
  });

  test('confirm marks the booking confirmed', () async {
    final adapter = FakeAdapter((o) => o.path.endsWith('/confirm')
        ? json({'data': appointmentJson(status: 'confirmed')})
        : json({'data': appointmentJson()}, status: 201));
    final c = makeContainer(adapter, MemoryTokenStorage());
    final controller = c.read(bookingProvider.notifier);
    await controller.hold(doctorId: 1, doctorName: 'x', slot: slot);

    await controller.confirm();

    expect(c.read(bookingProvider).confirmed, isTrue);
    expect(adapter.requests.last.path, '/appointments/10/confirm');
  });

  test('HOLD_EXPIRED from the server is remembered', () async {
    final adapter = FakeAdapter((o) => o.path.endsWith('/confirm')
        ? json({'code': 'HOLD_EXPIRED', 'message': 'مهلت رزرو موقت تمام شده است.'}, status: 409)
        : json({'data': appointmentJson()}, status: 201));
    final c = makeContainer(adapter, MemoryTokenStorage());
    final controller = c.read(bookingProvider.notifier);
    await controller.hold(doctorId: 1, doctorName: 'x', slot: slot);

    await controller.confirm();

    expect(c.read(bookingProvider).holdExpired, isTrue);
    expect(c.read(bookingProvider).confirmed, isFalse);
  });

  test('cancelling a hold clears the active booking', () async {
    final adapter = FakeAdapter((o) => o.path.endsWith('/cancel')
        ? json({'data': appointmentJson(status: 'cancelled')})
        : json({'data': appointmentJson()}, status: 201));
    final c = makeContainer(adapter, MemoryTokenStorage());
    final controller = c.read(bookingProvider.notifier);
    await controller.hold(doctorId: 1, doctorName: 'x', slot: slot);

    expect(await controller.cancelHold(), isTrue);

    expect(c.read(bookingProvider).active, isNull);
  });
}
