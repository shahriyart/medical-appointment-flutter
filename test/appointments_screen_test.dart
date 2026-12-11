import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medical_appointment_app/core/network/dio_provider.dart';
import 'package:medical_appointment_app/features/appointments/presentation/appointments_screen.dart';

import 'helpers/booking.dart';
import 'helpers/fakes.dart';

Future<void> pumpList(WidgetTester tester, FakeAdapter adapter) async {
  final router = GoRouter(initialLocation: '/appointments', routes: [
    GoRoute(path: '/appointments', builder: (_, _) => const AppointmentsScreen()),
    GoRoute(path: '/booking', builder: (_, _) => const Text('booking-page')),
  ]);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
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

ResponseBody page(List<Map<String, Object?>> items) => json({
      'data': items,
      'meta': {'current_page': 1, 'last_page': 1, 'per_page': 20, 'total': items.length},
    });

void main() {
  testWidgets('lists upcoming appointments with Jalali date and status', (tester) async {
    await pumpList(
      tester,
      FakeAdapter((_) => page([
            appointmentJson(id: 10, status: 'confirmed', withDoctor: true),
            appointmentJson(id: 11, status: 'pending', withDoctor: true),
          ])),
    );

    expect(find.byKey(const Key('appointment-10')), findsOneWidget);
    expect(find.text('تأیید شده'), findsOneWidget);
    expect(find.text('در انتظار تأیید'), findsOneWidget);
    expect(find.textContaining('۱۴ آذر ۱۴۰۵'), findsNWidgets(2));
    expect(find.byKey(const Key('cancel-10')), findsOneWidget);
    expect(find.byKey(const Key('resume-11')), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('cancelling asks for confirmation first', (tester) async {
    final requests = <String>[];
    var cancelled = false;
    await pumpList(
      tester,
      FakeAdapter((o) {
        requests.add(o.path);
        if (o.path.endsWith('/cancel')) {
          cancelled = true;
          return json({'data': appointmentJson(status: 'cancelled')});
        }
        return page(cancelled ? [] : [appointmentJson(id: 10, status: 'confirmed', withDoctor: true)]);
      }),
    );

    await tester.tap(find.byKey(const Key('cancel-10')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('خیر'));
    await tester.pumpAndSettle();
    expect(requests.any((p) => p.endsWith('/cancel')), isFalse);

    await tester.tap(find.byKey(const Key('cancel-10')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirmCancel')));
    await tester.pumpAndSettle();

    expect(requests.where((p) => p.endsWith('/cancel')), hasLength(1));
    expect(find.text('نوبت آینده‌ای ندارید.'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('a pending hold can be resumed', (tester) async {
    await pumpList(
      tester,
      FakeAdapter((_) => page([appointmentJson(id: 11, status: 'pending', withDoctor: true)])),
    );

    await tester.tap(find.byKey(const Key('resume-11')));
    await tester.pumpAndSettle();

    expect(find.text('booking-page'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('the past tab loads the past scope without actions', (tester) async {
    final scopes = <Object?>[];
    await pumpList(
      tester,
      FakeAdapter((o) {
        scopes.add(o.queryParameters['scope']);
        return page(o.queryParameters['scope'] == 'past'
            ? [appointmentJson(id: 20, status: 'completed', withDoctor: true)]
            : []);
      }),
    );

    await tester.tap(find.text('گذشته'));
    await tester.pumpAndSettle();

    expect(scopes, contains('past'));
    expect(find.text('انجام شده'), findsOneWidget);
    expect(find.byKey(const Key('cancel-20')), findsNothing);
    await unmount(tester);
  });
}
