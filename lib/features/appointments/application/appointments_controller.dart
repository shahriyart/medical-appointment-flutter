import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_failure.dart';
import '../../booking/data/booking_api.dart';
import '../../booking/data/booking_models.dart';

part 'appointments_controller.freezed.dart';

enum AppointmentScope { upcoming, past }

@freezed
abstract class AppointmentsListState with _$AppointmentsListState {
  const AppointmentsListState._();

  const factory AppointmentsListState({
    @Default(<Appointment>[]) List<Appointment> items,
    @Default(0) int page,
    @Default(0) int lastPage,
    @Default(false) bool loading,
    @Default(false) bool loadingMore,
    String? error,
    String? loadMoreError,
    /// نوبتی که درخواست لغوش در جریان است
    int? cancellingId,
  }) = _AppointmentsListState;

  bool get hasMore => page < lastPage;
}

class AppointmentsListController extends Notifier<AppointmentsListState> {
  AppointmentsListController(this.scope);

  final AppointmentScope scope;
  int _generation = 0;

  @override
  AppointmentsListState build() {
    Future.microtask(() {
      if (ref.mounted) refresh();
    });
    return const AppointmentsListState(loading: true);
  }

  Future<void> refresh() => _fetch(1);

  Future<void> loadMore() {
    if (!state.hasMore ||
        state.loading ||
        state.loadingMore ||
        state.loadMoreError != null) {
      return Future.value();
    }
    return _fetch(state.page + 1);
  }

  Future<void> retryLoadMore() {
    state = state.copyWith(loadMoreError: null);
    return loadMore();
  }

  /// پیام خطا را برمی‌گرداند (null یعنی موفق). مهلت ۱۲۰ دقیقه را سرور تعیین می‌کند.
  Future<String?> cancel(int id) async {
    if (state.cancellingId != null) return null;
    state = state.copyWith(cancellingId: id);
    try {
      await ref.read(bookingApiProvider).cancel(id);
      if (!ref.mounted) return null;
      state = state.copyWith(cancellingId: null);
      await refresh();
      return null;
    } on ApiFailure catch (f) {
      if (!ref.mounted) return null;
      state = state.copyWith(cancellingId: null);
      return f.message;
    }
  }

  Future<void> _fetch(int page) async {
    final first = page == 1;
    final generation = first ? ++_generation : _generation;
    state = first
        ? state.copyWith(loading: true, loadingMore: false, error: null, loadMoreError: null)
        : state.copyWith(loadingMore: true, loadMoreError: null);
    try {
      final result = await ref
          .read(bookingApiProvider)
          .mine(scope: scope.name, page: page);
      if (!ref.mounted || generation != _generation) return;
      final merged = first
          ? result.items
          : {for (final a in [...state.items, ...result.items]) a.id: a}.values.toList();
      state = state.copyWith(
        items: merged,
        page: result.currentPage,
        lastPage: result.lastPage,
        loading: false,
        loadingMore: false,
      );
    } on ApiFailure catch (f) {
      if (!ref.mounted || generation != _generation) return;
      state = first
          ? state.copyWith(loading: false, error: f.message)
          : state.copyWith(loadingMore: false, loadMoreError: f.message);
    }
  }
}

final upcomingAppointmentsProvider =
    NotifierProvider.autoDispose<AppointmentsListController, AppointmentsListState>(
  () => AppointmentsListController(AppointmentScope.upcoming),
);

final pastAppointmentsProvider =
    NotifierProvider.autoDispose<AppointmentsListController, AppointmentsListState>(
  () => AppointmentsListController(AppointmentScope.past),
);
