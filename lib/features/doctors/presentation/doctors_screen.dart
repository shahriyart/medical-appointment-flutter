import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../router/routes.dart';
import '../application/doctors_controller.dart';
import 'doctor_card.dart';

class DoctorsScreen extends ConsumerStatefulWidget {
  const DoctorsScreen({super.key, this.initialSpecialty});

  /// از chip تخصص در صفحه‌ی اصلی
  final String? initialSpecialty;

  @override
  ConsumerState<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends ConsumerState<DoctorsScreen> {
  final _scroll = ScrollController();
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    final initial = widget.initialSpecialty;
    if (initial != null && initial.isNotEmpty) {
      // تغییر provider وسط ساخت widget مجاز نیست؛ microtask قبل از microtask
      // اولیه‌ی خود controller اجرا می‌شود و آن را بی‌اثر می‌کند.
      Future.microtask(() {
        if (mounted) ref.read(doctorsListProvider.notifier).selectSpecialty(initial);
      });
    }
    _scroll.addListener(() {
      if (_scroll.hasClients && _scroll.position.extentAfter < 400) {
        ref.read(doctorsListProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(doctorsListProvider);
    final controller = ref.read(doctorsListProvider.notifier);

    // خطای refresh وقتی فهرست پر است نباید فهرست را پاک کند؛ فقط خبر می‌دهیم
    ref.listen(doctorsListProvider.select((s) => s.error), (_, error) {
      if (error != null && ref.read(doctorsListProvider).items.isNotEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error)));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('پزشکان')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              key: const Key('doctorSearch'),
              controller: _search,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'جستجوی نام پزشک',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: ListenableBuilder(
                  listenable: _search,
                  builder: (_, _) => _search.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          tooltip: 'پاک کردن',
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _search.clear();
                            controller.setQuery('');
                          },
                        ),
                ),
              ),
              onChanged: controller.setQuery,
            ),
          ),
          _SpecialtyChips(
            selected: state.specialty,
            onSelected: controller.selectSpecialty,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.refresh,
              child: _body(state, controller),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(DoctorsListState state, DoctorsListController controller) {
    const physics = AlwaysScrollableScrollPhysics();

    if (state.items.isEmpty) {
      final Widget child;
      if (state.loading) {
        child = const CircularProgressIndicator();
      } else if (state.error != null) {
        child = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              key: const Key('doctorsRetry'),
              onPressed: controller.refresh,
              child: const Text('تلاش دوباره'),
            ),
          ],
        );
      } else {
        child = const Text('پزشکی پیدا نشد.');
      }
      // داخل ListView تا pull-to-refresh در حالت خالی هم کار کند
      return ListView(
        controller: _scroll,
        physics: physics,
        children: [
          const SizedBox(height: 120),
          Center(child: child),
        ],
      );
    }

    return ListView.builder(
      controller: _scroll,
      physics: physics,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: state.items.length + 1,
      itemBuilder: (context, i) {
        if (i < state.items.length) {
          final doctor = state.items[i];
          return DoctorCard(
            key: Key('doctorCard-${doctor.id}'),
            doctor: doctor,
            onTap: () => context.push(Routes.doctorPath(doctor.id)),
          );
        }
        if (state.loadingMore) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (state.loadMoreError != null) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(state.loadMoreError!, textAlign: TextAlign.center),
                TextButton(
                  key: const Key('loadMoreRetry'),
                  onPressed: controller.retryLoadMore,
                  child: const Text('تلاش دوباره'),
                ),
              ],
            ),
          );
        }
        return const SizedBox(height: 16);
      },
    );
  }
}

class _SpecialtyChips extends ConsumerWidget {
  const _SpecialtyChips({required this.selected, required this.onSelected});

  final String? selected;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // اگر این درخواست شکست بخورد، فیلتر نشان داده نمی‌شود ولی فهرست کار می‌کند
    final specialties = ref.watch(specialtiesProvider).value ?? const <String>[];
    if (specialties.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          ChoiceChip(
            key: const Key('specialtyAll'),
            label: const Text('همه'),
            selected: selected == null,
            onSelected: (_) => onSelected(null),
          ),
          for (final s in specialties) ...[
            const SizedBox(width: 8),
            ChoiceChip(
              key: Key('specialty-$s'),
              label: Text(s),
              selected: selected == s,
              onSelected: (_) => onSelected(s),
            ),
          ],
        ],
      ),
    );
  }
}
