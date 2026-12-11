import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medical_appointment_app/core/network/api_failure.dart';
import 'package:medical_appointment_app/core/network/dio_provider.dart';
import 'package:medical_appointment_app/features/doctors/presentation/doctor_detail_screen.dart';
import 'package:medical_appointment_app/features/doctors/presentation/doctors_screen.dart';

import 'helpers/doctors.dart';
import 'helpers/fakes.dart';

Future<void> pumpScreen(WidgetTester tester, FakeAdapter adapter, Widget home) async {
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(
          Dio(BaseOptions(baseUrl: 'https://example.test/api'))
            ..httpClientAdapter = adapter,
        ),
      ],
      child: MaterialApp(
        locale: const Locale('fa', 'IR'),
        supportedLocales: const [Locale('fa', 'IR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// حذف درخواست‌های ناتمام و timerها.
Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

ResponseBody route(RequestOptions o, {ResponseBody Function(RequestOptions)? list}) =>
    o.path == '/doctors/specialties'
        ? json({'data': ['dentist', 'general']})
        : (list ?? (_) => doctorsPage([1, 2]))(o);

List<RequestOptions> listRequests(FakeAdapter a) =>
    a.requests.where((r) => r.path == '/doctors').toList();

void main() {
  testWidgets('shows doctors and specialty chips', (tester) async {
    await pumpScreen(tester, FakeAdapter(route), const DoctorsScreen());

    expect(find.byKey(const Key('doctorCard-1')), findsOneWidget);
    expect(find.text('پزشک 2'), findsOneWidget);
    expect(find.byKey(const Key('specialty-dentist')), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('specialty chip filters the list', (tester) async {
    final adapter = FakeAdapter(route);
    await pumpScreen(tester, adapter, const DoctorsScreen());

    await tester.tap(find.byKey(const Key('specialty-dentist')));
    await tester.pumpAndSettle();

    expect(listRequests(adapter).last.queryParameters['specialty'], 'dentist');
    await unmount(tester);
  });

  testWidgets('search is debounced and ignores a single character', (tester) async {
    final adapter = FakeAdapter(route);
    await pumpScreen(tester, adapter, const DoctorsScreen());
    expect(listRequests(adapter), hasLength(1));

    await tester.enterText(find.byKey(const Key('doctorSearch')), 'ر');
    await tester.pump(const Duration(milliseconds: 500));
    expect(listRequests(adapter), hasLength(1));

    await tester.enterText(find.byKey(const Key('doctorSearch')), 'رض');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byKey(const Key('doctorSearch')), 'رضا');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(listRequests(adapter), hasLength(2));
    expect(listRequests(adapter).last.queryParameters['q'], 'رضا');
    await unmount(tester);
  });

  testWidgets('shows an empty state', (tester) async {
    await pumpScreen(
      tester,
      FakeAdapter((o) => route(o, list: (_) => doctorsPage([]))),
      const DoctorsScreen(),
    );

    expect(find.text('پزشکی پیدا نشد.'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('shows an error and retries', (tester) async {
    var fail = true;
    final adapter = FakeAdapter(
      (o) => route(o, list: (o) => fail ? offline(o) : doctorsPage([1])),
    );
    await pumpScreen(tester, adapter, const DoctorsScreen());
    expect(find.text(networkErrorMessage), findsOneWidget);

    fail = false;
    await tester.tap(find.byKey(const Key('doctorsRetry')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('doctorCard-1')), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('scrolling to the end loads the next page', (tester) async {
    final adapter = FakeAdapter(
      (o) => route(o, list: (o) {
        final page = o.queryParameters['page'] as int;
        return doctorsPage(
          page == 1 ? [for (var i = 1; i <= 20; i++) i] : [21],
          page: page,
          last: 2,
        );
      }),
    );
    await pumpScreen(tester, adapter, const DoctorsScreen());

    await tester.drag(find.byKey(const Key('doctorCard-1')), const Offset(0, -6000));
    await tester.pumpAndSettle();

    expect(listRequests(adapter).last.queryParameters['page'], 2);
    await unmount(tester);
  });

  testWidgets('detail screen shows bio and fee', (tester) async {
    await pumpScreen(
      tester,
      FakeAdapter((_) => json({'data': doctorJson(7, name: 'دکتر نمونه', fee: 500000, bio: 'متخصص قلب')})),
      const DoctorDetailScreen(id: 7),
    );

    expect(find.text('دکتر نمونه'), findsOneWidget);
    expect(find.text('متخصص قلب'), findsOneWidget);
    expect(find.text('ویزیت: ۵۰۰٬۰۰۰ ریال'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('detail screen shows the server message on 404', (tester) async {
    await pumpScreen(
      tester,
      FakeAdapter((_) => json({'code': 'NOT_FOUND', 'message': 'مورد درخواستی پیدا نشد.'}, status: 404)),
      const DoctorDetailScreen(id: 99),
    );

    expect(find.text('مورد درخواستی پیدا نشد.'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('initial specialty is applied with a single filtered request', (tester) async {
    final adapter = FakeAdapter(route);
    await pumpScreen(tester, adapter, const DoctorsScreen(initialSpecialty: 'dentist'));

    final requests = listRequests(adapter);
    expect(requests, hasLength(1));
    expect(requests.single.queryParameters['specialty'], 'dentist');
    await unmount(tester);
  });
}