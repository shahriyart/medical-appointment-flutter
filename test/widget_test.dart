import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medical_appointment_app/app.dart';
import 'package:medical_appointment_app/core/clock.dart';
import 'package:medical_appointment_app/core/network/api_failure.dart';
import 'package:medical_appointment_app/core/network/auth_events.dart';
import 'package:medical_appointment_app/core/network/auth_interceptor.dart';
import 'package:medical_appointment_app/core/network/dio_provider.dart';
import 'package:medical_appointment_app/core/storage/token_storage.dart';

import 'helpers/fakes.dart';

Future<void> pumpApp(
  WidgetTester tester,
  FakeAdapter adapter,
  MemoryTokenStorage storage,
) async {
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        tokenStorageProvider.overrideWithValue(storage),
        // ساعت جعلی تست که با pump جلو می‌رود
        clockProvider.overrideWithValue(() => tester.binding.clock.now()),
        dioProvider.overrideWith((ref) {
          final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api'))
            ..httpClientAdapter = adapter;
          dio.interceptors.add(
            AuthInterceptor(storage, ref.watch(authEventsProvider)),
          );
          return dio;
        }),
      ],
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
}

/// حذف درخت، timerهای شمارش معکوس را لغو می‌کند.
Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

Future<void> requestCode(WidgetTester tester) async {
  await tester.enterText(find.byKey(const Key('phoneField')), '۰۹۱۲۳۴۵۶۷۸۹');
  await tester.tap(find.byKey(const Key('sendButton')));
  await tester.pumpAndSettle();
}

ButtonStyleButton button(WidgetTester tester, String key) =>
    tester.widget<ButtonStyleButton>(find.byKey(Key(key)));

void main() {
  testWidgets('login screen is RTL', (tester) async {
    await pumpApp(tester, FakeAdapter((_) => json(sendOk)), MemoryTokenStorage());

    final context = tester.element(find.byKey(const Key('sendButton')));
    expect(Directionality.of(context), TextDirection.rtl);
    await unmount(tester);
  });

  testWidgets('resend unlocks after 60s and the code expires after 120s',
      (tester) async {
    final adapter = FakeAdapter((_) => json(sendOk));
    await pumpApp(tester, adapter, MemoryTokenStorage());
    await requestCode(tester);

    expect(adapter.requests.single.data, {'phone': '09123456789'});
    expect(button(tester, 'resendButton').onPressed, isNull);

    await tester.pump(const Duration(seconds: 61));
    expect(button(tester, 'resendButton').onPressed, isNotNull);
    expect(button(tester, 'verifyButton').onPressed, isNotNull);

    await tester.pump(const Duration(seconds: 60));
    expect(button(tester, 'verifyButton').onPressed, isNull);
    expect(find.text('کد منقضی شد؛ کد جدید بگیرید.'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('shows the VPN message on network errors', (tester) async {
    await pumpApp(tester, FakeAdapter(offline), MemoryTokenStorage());
    await requestCode(tester);

    expect(find.text(networkErrorMessage), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('shows the SMS failure on 502', (tester) async {
    await pumpApp(
      tester,
      FakeAdapter((_) => json({'message': 'ارسال پیامک ناموفق بود.'}, status: 502)),
      MemoryTokenStorage(),
    );
    await requestCode(tester);

    expect(find.text('ارسال پیامک ناموفق بود.'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('new user logs in, completes the profile and reaches home',
      (tester) async {
    final storage = MemoryTokenStorage();
    final adapter = FakeAdapter(
      (o) => switch (o.path) {
        '/auth/otp/send' => json(sendOk),
        '/auth/otp/verify' => json({'token': 't1', 'user': userJson()}),
        // صفحه‌ی اصلی بعد از ورود، تخصص‌ها را می‌خواند
        '/doctors/specialties' => json({'data': ['قلب']}),
        _ => json({
            'profile': {
              'first_name': 'علی',
              'last_name': 'احمدی',
              'phone': '09123456789',
              'birth_date': null,
              'gender': null,
              'has_national_code': false,
              'profile_completed': true,
            },
          }),
      },
    );
    await pumpApp(tester, adapter, storage);
    await requestCode(tester);

    await tester.enterText(find.byKey(const Key('codeField')), '۱۲۳۴۵۶');
    await tester.tap(find.byKey(const Key('verifyButton')));
    await tester.pumpAndSettle();

    expect(storage.token, 't1');
    expect(find.text('تکمیل پروفایل'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('firstName')), 'علی');
    await tester.enterText(find.byKey(const Key('lastName')), 'احمدی');
    await tester.ensureVisible(find.byKey(const Key('saveProfile')));
    await tester.tap(find.byKey(const Key('saveProfile')));
    await tester.pumpAndSettle();

    // آخرین درخواست دیگر PATCH نیست: صفحه‌ی اصلی specialties را می‌خواند
    final patch = adapter.requests.singleWhere((r) => r.method == 'PATCH');
    expect(patch.headers['Authorization'], 'Bearer t1');
    expect(find.byKey(const Key('homeGreeting')), findsOneWidget);
    await unmount(tester);
  });
}