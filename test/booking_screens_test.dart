import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medical_appointment_app/core/clock.dart';
import 'package:medical_appointment_app/core/network/dio_provider.dart';
import 'package:medical_appointment_app/core/utils/digits.dart';
import 'package:medical_appointment_app/features/booking/presentation/booking_screen.dart';
import 'package:medical_appointment_app/features/doctors/presentation/doctor_detail_screen.dart';

import 'helpers/booking.dart';
import 'helpers/doctors.dart';
import 'helpers/fakes.dart';

const _taken = {'code': 'SLOT_ALREADY_TAKEN', 'message': 'این نوبت قبلاً رزرو شده است.'};

FakeAdapter backend(WidgetTester tester, {bool taken = false, void Function(String path)? onCancel}) {
  return FakeAdapter((o) {
    switch (o.path) {
      case '/doctors/1':
        return json({'data': doctorJson(1, name: 'دکتر نمونه')});
      case '/doctors/1/slots':
        return json({
          'data': [
            slotJson('2026-12-05', '09:00'),
            slotJson('2026-12-05', '09:30'),
            slotJson('2026-12-06', '10:00'),
          ],
        });
      case '/appointments/hold':
        if (taken) return json(_taken, status: 409);
        return json({
          'data': appointmentJson(holdExpiresAt: tester.binding.clock.now().add(const Duration(minutes: 10))),
        }, status: 201);
      case '/appointments/10/confirm':
        return json({'data': appointmentJson(status: 'confirmed')});
      case '/appointments/10/cancel':
        onCancel?.call(o.path);
        return json({'data': appointmentJson(status: 'cancelled')});
    }
    throw StateError('unexpected ${o.path}');
  });
}

Future<void> pumpFlow(WidgetTester tester, FakeAdapter adapter) async {
  // سطح بلند تا chipها و دکمه‌ی پایین بدون اسکرول در دسترس باشند
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // Routes.home همان '/' است؛ دکمه‌ی «پایان» با go به آن برمی‌گردد
  final router = GoRouter(initialLocation: '/slots', routes: [
    GoRoute(path: '/', builder: (_, _) => const Text('home-page')),
    GoRoute(path: '/slots', builder: (_, _) => const DoctorDetailScreen(id: 1)),
    GoRoute(path: '/booking', builder: (_, _) => const BookingScreen()),
  ]);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        clockProvider.overrideWithValue(() => tester.binding.clock.now()),
        dioProvider.overrideWithValue(
          Dio(BaseOptions(baseUrl: 'https://example.test/api'))..httpClientAdapter = adapter,
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        locale: const Locale('fa', 'IR'),
        supportedLocales: const [Locale('fa', 'IR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

Finder slotChip(String date, String time) => find.byKey(Key('slot-${isoAt(date, time)}'));

bool holdEnabled(WidgetTester tester) =>
    tester.widget<ButtonStyleButton>(find.byKey(const Key('holdButton'))).onPressed != null;

Future<void> pickAndHold(WidgetTester tester) async {
  await tester.tap(slotChip('2026-12-05', '09:00'));
  await tester.pump();
  await tester.tap(find.byKey(const Key('holdButton')));
  await tester.pumpAndSettle();
}

/// «مهلت تأیید: ۹:۵۷» -> 597
int countdownSeconds(WidgetTester tester) {
  final text = tester.widget<Text>(find.byKey(const Key('countdown'))).data!;
  final parts = toEnglishDigits(text.split(': ').last).split(':').map(int.parse).toList();
  return parts[0] * 60 + parts[1];
}

void main() {
  testWidgets('groups slots by day and enables hold only after a pick', (tester) async {
    await pumpFlow(tester, backend(tester));

    expect(slotChip('2026-12-05', '09:00'), findsOneWidget);
    expect(slotChip('2026-12-06', '10:00'), findsNothing);
    expect(holdEnabled(tester), isFalse);

    await tester.tap(find.byKey(const Key('day-2026-12-06')));
    await tester.pump();
    expect(slotChip('2026-12-06', '10:00'), findsOneWidget);
    expect(slotChip('2026-12-05', '09:00'), findsNothing);

    await tester.tap(slotChip('2026-12-06', '10:00'));
    await tester.pump();
    expect(holdEnabled(tester), isTrue);
    await unmount(tester);
  });

  testWidgets('holding a slot opens the countdown', (tester) async {
    final adapter = backend(tester);
    await pumpFlow(tester, adapter);

    await pickAndHold(tester);

    expect(adapter.requests.last.headers['Idempotency-Key'], isNotNull);
    expect(countdownSeconds(tester), inInclusiveRange(590, 600));
    final before = countdownSeconds(tester);
    await tester.pump(const Duration(seconds: 30));
    expect(countdownSeconds(tester), lessThanOrEqualTo(before - 29));
    await unmount(tester);
  });

  testWidgets('the screen locks when the hold expires', (tester) async {
    await pumpFlow(tester, backend(tester));
    await pickAndHold(tester);

    await tester.pump(const Duration(minutes: 11));

    expect(find.byKey(const Key('expiredText')), findsOneWidget);
    expect(find.byKey(const Key('confirmButton')), findsNothing);
    await unmount(tester);
  });

  testWidgets('confirming shows the success page', (tester) async {
    await pumpFlow(tester, backend(tester));
    await pickAndHold(tester);

    await tester.tap(find.byKey(const Key('confirmButton')));
    await tester.pumpAndSettle();

    expect(find.text('نوبت شما ثبت شد.'), findsOneWidget);
    expect(find.byKey(const Key('doneButton')), findsOneWidget);

    await tester.tap(find.byKey(const Key('doneButton')));
    await tester.pumpAndSettle();
    expect(find.text('home-page'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('cancelling the hold returns to the slots', (tester) async {
    final cancelled = <String>[];
    await pumpFlow(tester, backend(tester, onCancel: cancelled.add));
    await pickAndHold(tester);

    await tester.tap(find.byKey(const Key('cancelHoldButton')));
    await tester.pumpAndSettle();

    expect(cancelled, ['/appointments/10/cancel']);
    expect(find.byKey(const Key('holdButton')), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('a taken slot shows the server message and stays on the slots', (tester) async {
    await pumpFlow(tester, backend(tester, taken: true));

    await pickAndHold(tester);

    expect(find.text('این نوبت قبلاً رزرو شده است.'), findsOneWidget);
    expect(find.byKey(const Key('holdButton')), findsOneWidget);
    await unmount(tester);
  });
}
