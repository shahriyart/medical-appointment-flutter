import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// کانال یک‌طرفه از لایه‌ی شبکه به session. بدون آن dio و session
/// به هم وابسته‌ی حلقوی می‌شوند و Riverpod خطا می‌دهد.
class AuthEvents {
  final _controller = StreamController<void>.broadcast();

  Stream<void> get onUnauthorized => _controller.stream;
  void unauthorized() => _controller.add(null);
  void dispose() => _controller.close();
}

final authEventsProvider = Provider<AuthEvents>((ref) {
  final events = AuthEvents();
  ref.onDispose(events.dispose);
  return events;
});
