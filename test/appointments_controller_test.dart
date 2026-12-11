import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/features/appointments/application/appointments_controller.dart';
import 'package:medical_appointment_app/features/booking/application/booking_controller.dart';
import 'package:medical_appointment_app/features/booking/data/booking_models.dart';

import 'helpers/booking.dart';
import 'helpers/container.dart';
import 'helpers/fakes.dart';

ProviderContainer start(FakeAdapter adapter) {
  final c = makeContainer(adapter, MemoryTokenStorage());
  c.listen(upcomingAppointmentsProvider, (_, _) {});
  return c;
}

Map<String, Object?> meta(int page, int last) =>
    {'current_page': page, 'last_page': last, 'per_page': 20, 'total': 2};

void main() {
  test('loads the upcoming scope with doctor info', () async {
    final adapter = FakeAdapter((_) => json({
          'data': [appointmentJson(status: 'confirmed', withDoctor: true)],
          'meta': meta(1, 1),
        }));
    final c = start(adapter);
    await pumpEventQueue();

    final state = c.read(upcomingAppointmentsProvider);
    expect(state.items.single.doctor!.displayName, 'دکتر نمونه');
    expect(adapter.requests.single.queryParameters, {'scope': 'upcoming', 'page': 1, 'per_page': 20});
  });

  test('loadMore appends the next page', () async {
    final adapter = FakeAdapter((o) {
      final page = o.queryParameters['page'] as int;
      return json({
        'data': [appointmentJson(id: page)],
        'meta': meta(page, 2),
      });
    });
    final c = start(adapter);
    await pumpEventQueue();

    await c.read(upcomingAppointmentsProvider.notifier).loadMore();

    expect(c.read(upcomingAppointmentsProvider).items.map((a) => a.id), [1, 2]);
  });

  test('cancel calls the API and reloads the list', () async {
    var cancelled = false;
    final adapter = FakeAdapter((o) {
      if (o.path.endsWith('/cancel')) {
        cancelled = true;
        return json({'data': appointmentJson(status: 'cancelled')});
      }
      return json({
        'data': cancelled ? [] : [appointmentJson(status: 'confirmed')],
        'meta': meta(1, 1),
      });
    });
    final c = start(adapter);
    await pumpEventQueue();

    final error = await c.read(upcomingAppointmentsProvider.notifier).cancel(10);

    expect(error, isNull);
    expect(c.read(upcomingAppointmentsProvider).items, isEmpty);
    expect(c.read(upcomingAppointmentsProvider).cancellingId, isNull);
  });

  test('cancel returns the server message when the deadline passed', () async {
    final adapter = FakeAdapter((o) => o.path.endsWith('/cancel')
        ? json({'code': 'CANCEL_DEADLINE_PASSED', 'message': 'لغو نوبت فقط تا 120 دقیقه قبل از شروع آن ممکن است.'}, status: 422)
        : json({'data': [appointmentJson(status: 'confirmed')], 'meta': meta(1, 1)}));
    final c = start(adapter);
    await pumpEventQueue();

    final error = await c.read(upcomingAppointmentsProvider.notifier).cancel(10);

    expect(error, 'لغو نوبت فقط تا 120 دقیقه قبل از شروع آن ممکن است.');
    expect(c.read(upcomingAppointmentsProvider).items, hasLength(1));
  });

  test('resume turns a listed hold into the active booking', () {
    final c = makeContainer(FakeAdapter(offline), MemoryTokenStorage());
    final appointment = Appointment.fromJson(appointmentJson(withDoctor: true));

    c.read(bookingProvider.notifier).resume(appointment);

    final active = c.read(bookingProvider).active!;
    expect(active.doctorName, 'دکتر نمونه');
    expect(active.doctorId, 1);
    expect(active.appointment.id, 10);
  });
}
