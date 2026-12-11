import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medical_appointment_app/core/network/dio_provider.dart';
import 'package:medical_appointment_app/features/auth/application/session_controller.dart';
import 'package:medical_appointment_app/features/auth/data/auth_models.dart';
import 'package:medical_appointment_app/features/home/home_screen.dart';

import 'helpers/fakes.dart';

class _SignedInSession extends SessionController {
  @override
  SessionState build() => const SessionState.signedIn(
        AppUser(id: 1, name: 'علی احمدی', phone: '09123456789', role: 'patient', profileCompleted: true),
      );
}

ResponseBody _backend(RequestOptions o) {
  switch (o.path) {
    case '/doctors/specialties':
      return json({'data': ['قلب', 'پوست']});
    case '/appointments/mine':
      return json({
        'data': <Object?>[],
        'meta': {'current_page': 1, 'last_page': 1, 'per_page': 20, 'total': 0},
      });
  }
  throw StateError('unexpected ${o.path}');
}

Future<GoRouter> pumpHome(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(initialLocation: '/', routes: [
    GoRoute(path: '/', builder: (_, _) => const HomeScreen()),
    GoRoute(path: '/doctors', builder: (_, _) => const Text('doctors-page')),
  ]);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        sessionProvider.overrideWith(_SignedInSession.new),
        dioProvider.overrideWithValue(
          Dio(BaseOptions(baseUrl: 'https://example.test/api'))..httpClientAdapter = FakeAdapter(_backend),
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
  return router;
}

void main() {
  testWidgets('greets the user and shows specialty chips', (tester) async {
    await pumpHome(tester);

    expect(find.text('سلام علی احمدی'), findsOneWidget);
    expect(find.byKey(const Key('home-specialty-قلب')), findsOneWidget);
    expect(find.byKey(const Key('home-specialty-پوست')), findsOneWidget);
  });

  testWidgets('a specialty chip opens the doctors list with that filter', (tester) async {
    final router = await pumpHome(tester);

    await tester.tap(find.byKey(const Key('home-specialty-قلب')));
    await tester.pumpAndSettle();

    expect(find.text('doctors-page'), findsOneWidget);
    expect(router.state.uri.path, '/doctors');
    expect(router.state.uri.queryParameters['specialty'], 'قلب');
  });

  testWidgets('bottom navigation switches to appointments and account', (tester) async {
    await pumpHome(tester);

    await tester.tap(find.text('نوبت‌های من'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('homeGreeting')), findsNothing);
    expect(find.byType(TabBar), findsOneWidget);

    await tester.tap(find.text('حساب من'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('logoutButton')), findsOneWidget);
  });
}
