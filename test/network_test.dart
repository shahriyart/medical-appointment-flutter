import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/core/network/api_failure.dart';
import 'package:medical_appointment_app/features/auth/application/session_controller.dart';
import 'package:medical_appointment_app/features/auth/data/auth_api.dart';
import 'package:medical_appointment_app/features/profile/data/profile_models.dart';

import 'helpers/container.dart';
import 'helpers/fakes.dart';

Future<ApiFailure> failureOf(Future<Object?> future) async {
  try {
    await future;
  } on ApiFailure catch (f) {
    return f;
  }
  throw TestFailure('expected ApiFailure');
}

void main() {
  late MemoryTokenStorage storage;
  setUp(() => storage = MemoryTokenStorage());

  test('adds the bearer token', () async {
    storage.token = 'abc';
    final adapter = FakeAdapter((_) => json({'user': userJson()}));
    await makeContainer(adapter, storage).read(authApiProvider).me();

    expect(adapter.requests.single.headers['Authorization'], 'Bearer abc');
    expect(
      adapter.requests.single.uri.toString(),
      'https://api.talaei.net/api/auth/me',
    );
  });

  test('signs out on 401', () async {
    storage.token = 'abc';
    var calls = 0;
    final adapter = FakeAdapter(
      (_) => calls++ == 0
          ? json({'user': userJson(completed: true)})
          : json({'code': 'UNAUTHENTICATED'}, status: 401),
    );
    final c = makeContainer(adapter, storage);
    c.listen(sessionProvider, (_, _) {});
    await pumpEventQueue();
    expect(c.read(sessionProvider), isA<SignedIn>());

    await failureOf(c.read(authApiProvider).me());
    await pumpEventQueue();

    expect(storage.token, isNull);
    expect(c.read(sessionProvider), isA<SignedOut>());
  });

  test('keeps the token when restore fails offline', () async {
    storage.token = 'abc';
    final c = makeContainer(FakeAdapter(offline), storage);
    c.listen(sessionProvider, (_, _) {});
    await pumpEventQueue();

    expect(c.read(sessionProvider), const SessionState.restoreFailed(networkErrorMessage));
    expect(storage.token, 'abc');
  });

  test('maps 422, 429, 502 and network errors', () async {
    final adapter = FakeAdapter(
      (_) => json({
        'code': 'VALIDATION_FAILED',
        'errors': {
          'phone': ['شماره موبایل معتبر نیست.'],
        },
      }, status: 422),
    );
    final api = makeContainer(adapter, storage).read(authApiProvider);

    expect((await failureOf(api.sendOtp('x'))).message, 'شماره موبایل معتبر نیست.');

    adapter.handler = (_) => json(
          {'message': 'زیاد', 'retry_after': 5},
          status: 429,
          headers: {'retry-after': '42'},
        );
    expect(await failureOf(api.sendOtp('x')), const ApiFailure.rateLimited(42, 'زیاد'));

    adapter.handler = (_) => json({'message': 'زیاد', 'retry_after': 5}, status: 429);
    expect(await failureOf(api.sendOtp('x')), const ApiFailure.rateLimited(5, 'زیاد'));

    adapter.handler = (_) => json({'message': 'پیامک'}, status: 502);
    expect(await failureOf(api.sendOtp('x')), const ApiFailure.smsFailed('پیامک'));

    adapter.handler = offline;
    expect((await failureOf(api.sendOtp('x'))).message, networkErrorMessage);
  });

  test('omits empty optional profile fields', () {
    expect(
      const ProfileUpdate(firstName: 'a', lastName: 'b').toJson(),
      {'first_name': 'a', 'last_name': 'b'},
    );
  });
}
