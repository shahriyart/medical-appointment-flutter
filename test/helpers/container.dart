import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medical_appointment_app/core/clock.dart';
import 'package:medical_appointment_app/core/network/dio_provider.dart';
import 'package:medical_appointment_app/core/storage/token_storage.dart';

import 'fakes.dart';

/// dio واقعیِ اپ با adapter جعلی.
ProviderContainer makeContainer(
  FakeAdapter adapter,
  MemoryTokenStorage storage, {
  DateTime Function()? clock,
}) {
  final container = ProviderContainer.test(
    retry: (_, _) => null,
    overrides: [
      tokenStorageProvider.overrideWithValue(storage),
      if (clock != null) clockProvider.overrideWithValue(clock),
    ],
  );
  container.read(dioProvider).httpClientAdapter = adapter;
  return container;
}
