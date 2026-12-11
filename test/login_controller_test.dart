import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/features/auth/application/login_controller.dart';

import 'helpers/container.dart';
import 'helpers/fakes.dart';

void main() {
  test('sends a normalized phone and starts both countdowns', () async {
    final adapter = FakeAdapter((_) => json(sendOk));
    final c = makeContainer(
      adapter,
      MemoryTokenStorage(),
      clock: () => DateTime.utc(2026, 12, 5),
    );
    c.listen(loginProvider, (_, _) {});

    await c.read(loginProvider.notifier).sendCode('+98 912 345 6789');

    final state = c.read(loginProvider);
    expect(adapter.requests.single.data, {'phone': '09123456789'});
    expect(state.step, LoginStep.code);
    expect(state.resendIn, 60);
    expect(state.expiresIn, 120);
  });

  test('does not call the server for an invalid phone', () async {
    final adapter = FakeAdapter((_) => json(sendOk));
    final c = makeContainer(adapter, MemoryTokenStorage());
    c.listen(loginProvider, (_, _) {});

    await c.read(loginProvider.notifier).sendCode('021');

    expect(adapter.requests, isEmpty);
    expect(c.read(loginProvider).error, isNotNull);
  });

  test('uses Retry-After on 429', () async {
    final adapter = FakeAdapter(
      (_) => json({'message': 'زیاد'}, status: 429, headers: {'retry-after': '90'}),
    );
    final c = makeContainer(
      adapter,
      MemoryTokenStorage(),
      clock: () => DateTime.utc(2026, 12, 5),
    );
    c.listen(loginProvider, (_, _) {});

    await c.read(loginProvider.notifier).sendCode('09123456789');

    expect(c.read(loginProvider).step, LoginStep.phone);
    expect(c.read(loginProvider).resendIn, 90);
    expect(c.read(loginProvider).error, 'زیاد');
  });
}
