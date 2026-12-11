import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 0 = خانه، 1 = نوبت‌های من، 2 = حساب من. در provider است تا بعد از ثبت نوبت
/// بتوان مستقیم به «نوبت‌های من» رفت.
class HomeTab extends Notifier<int> {
  @override
  int build() => 0;

  void select(int index) => state = index;
}

final homeTabProvider = NotifierProvider<HomeTab, int>(HomeTab.new);
