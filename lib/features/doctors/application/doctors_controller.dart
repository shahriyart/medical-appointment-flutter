import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_failure.dart';
import '../data/doctor_models.dart';
import '../data/doctors_api.dart';

part 'doctors_controller.freezed.dart';

/// سرور برای `q` حداقل ۲ حرف می‌خواهد.
const minSearchLength = 2;
const searchDebounce = Duration(milliseconds: 400);

@freezed
abstract class DoctorsListState with _$DoctorsListState {
  const DoctorsListState._();

  const factory DoctorsListState({
    @Default(<Doctor>[]) List<Doctor> items,
    @Default(0) int page,
    @Default(0) int lastPage,
    /// بارگذاری صفحه‌ی اول (یا refresh)
    @Default(false) bool loading,
    @Default(false) bool loadingMore,
    /// خطای صفحه‌ی اول
    String? error,
    /// خطای صفحه‌های بعدی
    String? loadMoreError,
    /// فیلتر نام؛ null یعنی بدون فیلتر
    String? query,
    String? specialty,
  }) = _DoctorsListState;

  bool get hasMore => page < lastPage;
}

class DoctorsListController extends Notifier<DoctorsListState> {
  Timer? _debounce;

  /// هر درخواست صفحه‌ی اول شماره‌ی جدید می‌گیرد؛ پاسخ درخواست قدیمی دور ریخته می‌شود.
  int _generation = 0;

  @override
  DoctorsListState build() {
    ref.onDispose(() => _debounce?.cancel());
    Future.microtask(() {
      // اگر صفحه قبلاً فیلتر اولیه را اعمال کرده، درخواست شروع شده است
      if (ref.mounted && _generation == 0) refresh();
    });
    return const DoctorsListState(loading: true);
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

  /// با هر تغییر متن صدا زده می‌شود؛ درخواست بعد از ۴۰۰ms سکوت می‌رود.
  void setQuery(String text) {
    _debounce?.cancel();
    _debounce = Timer(searchDebounce, () {
      final trimmed = text.trim();
      final effective = trimmed.length >= minSearchLength ? trimmed : null;
      if (effective != state.query) {
        _applyFilters(query: effective, specialty: state.specialty);
      }
    });
  }

  void selectSpecialty(String? specialty) {
    if (specialty != state.specialty) {
      _applyFilters(query: state.query, specialty: specialty);
    }
  }

  void _applyFilters({required String? query, required String? specialty}) {
    state = state.copyWith(
      query: query,
      specialty: specialty,
      items: const [],
      page: 0,
      lastPage: 0,
      error: null,
      loadMoreError: null,
    );
    _fetch(1);
  }

  Future<void> _fetch(int page) async {
    final first = page == 1;
    final generation = first ? ++_generation : _generation;
    state = first
        ? state.copyWith(loading: true, loadingMore: false, error: null, loadMoreError: null)
        : state.copyWith(loadingMore: true, loadMoreError: null);
    try {
      final result = await ref.read(doctorsApiProvider).list(
            q: state.query,
            specialty: state.specialty,
            page: page,
          );
      if (!ref.mounted || generation != _generation) return;
      // اگر بین دو صفحه رکوردی اضافه شود، ممکن است تکراری بیاید
      final merged = first
          ? result.items
          : {for (final d in [...state.items, ...result.items]) d.id: d}
              .values
              .toList();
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

final doctorsListProvider =
    NotifierProvider.autoDispose<DoctorsListController, DoctorsListState>(
  DoctorsListController.new,
);

final specialtiesProvider = FutureProvider.autoDispose<List<String>>(
  (ref) => ref.watch(doctorsApiProvider).specialties(),
);

final doctorDetailProvider = FutureProvider.autoDispose.family<Doctor, int>(
  (ref, id) => ref.watch(doctorsApiProvider).detail(id),
);
