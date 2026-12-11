import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/core/network/api_failure.dart';
import 'package:medical_appointment_app/features/doctors/application/doctors_controller.dart';

import 'helpers/container.dart';
import 'helpers/doctors.dart';
import 'helpers/fakes.dart';

Future<ProviderContainer> start(FakeAdapter adapter) async {
  final c = makeContainer(adapter, MemoryTokenStorage());
  c.listen(doctorsListProvider, (_, _) {});
  await pumpEventQueue();
  return c;
}

List<int> ids(DoctorsListState s) => s.items.map((d) => d.id).toList();

void main() {
  test('loads the first page without filters', () async {
    final adapter = FakeAdapter((_) => doctorsPage([1, 2]));
    final c = await start(adapter);

    final state = c.read(doctorsListProvider);
    expect(ids(state), [1, 2]);
    expect(state.loading, isFalse);
    expect(state.hasMore, isFalse);
    expect(adapter.requests.single.queryParameters, {'page': 1, 'per_page': 20});
  });

  test('loadMore appends pages and stops after the last one', () async {
    final adapter = FakeAdapter((o) {
      final page = o.queryParameters['page'] as int;
      return doctorsPage(page == 1 ? [1, 2] : [3], page: page, last: 2);
    });
    final c = await start(adapter);
    final controller = c.read(doctorsListProvider.notifier);

    await controller.loadMore();
    await controller.loadMore();

    expect(ids(c.read(doctorsListProvider)), [1, 2, 3]);
    expect(adapter.requests, hasLength(2));
  });

  test('drops duplicates when records shift between pages', () async {
    final adapter = FakeAdapter((o) {
      final page = o.queryParameters['page'] as int;
      return doctorsPage(page == 1 ? [1, 2] : [2, 3], page: page, last: 2);
    });
    final c = await start(adapter);

    await c.read(doctorsListProvider.notifier).loadMore();

    expect(ids(c.read(doctorsListProvider)), [1, 2, 3]);
  });

  test('a stale response never overwrites a newer filter', () async {
    final adapter = GatedAdapter((o) {
      return doctorsPage(o.queryParameters['specialty'] == 'a' ? [1] : [2]);
    })..gates['a'] = Completer<void>();
    final c = await start(adapter);
    final controller = c.read(doctorsListProvider.notifier);

    controller.selectSpecialty('a'); // کند
    await pumpEventQueue();
    controller.selectSpecialty('b'); // سریع
    await pumpEventQueue();
    adapter.gates['a']!.complete();
    await pumpEventQueue();

    final state = c.read(doctorsListProvider);
    expect(state.specialty, 'b');
    expect(ids(state), [2]);
    expect(state.loading, isFalse);
  });

  test('a failed next page can be retried', () async {
    var fail = true;
    final adapter = FakeAdapter((o) {
      final page = o.queryParameters['page'] as int;
      if (page == 2 && fail) return offline(o);
      return doctorsPage(page == 1 ? [1] : [2], page: page, last: 2);
    });
    final c = await start(adapter);
    final controller = c.read(doctorsListProvider.notifier);

    await controller.loadMore();
    var state = c.read(doctorsListProvider);
    expect(state.loadMoreError, networkErrorMessage);
    expect(ids(state), [1]);

    final calls = adapter.requests.length;
    await controller.loadMore(); // تا retry صریح، دوباره درخواست نمی‌دهد
    expect(adapter.requests, hasLength(calls));

    fail = false;
    await controller.retryLoadMore();
    state = c.read(doctorsListProvider);
    expect(ids(state), [1, 2]);
    expect(state.loadMoreError, isNull);
  });

  test('first page failure shows the network message', () async {
    final c = await start(FakeAdapter(offline));

    expect(c.read(doctorsListProvider).error, networkErrorMessage);
  });

  test('initial specialty avoids a duplicate unfiltered request', () async {
    final adapter = FakeAdapter((_) => doctorsPage([1]));
    final c = makeContainer(adapter, MemoryTokenStorage());
    c.listen(doctorsListProvider, (_, _) {});
    c.read(doctorsListProvider.notifier).selectSpecialty('قلب');
    await pumpEventQueue();

    expect(adapter.requests, hasLength(1));
    expect(adapter.requests.single.queryParameters['specialty'], 'قلب');
  });
}
