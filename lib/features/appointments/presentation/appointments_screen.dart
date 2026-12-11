import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/digits.dart';
import '../../../core/utils/jalali_dates.dart';
import '../../../core/utils/local_time.dart';
import '../../../router/routes.dart';
import '../../booking/application/booking_controller.dart';
import '../../booking/data/booking_models.dart';
import '../application/appointment_status.dart';
import '../application/appointments_controller.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('نوبت‌های من'),
          bottom: const TabBar(
            tabs: [Tab(text: 'آینده'), Tab(text: 'گذشته')],
          ),
        ),
        body: const TabBarView(
          children: [
            AppointmentsTab(scope: AppointmentScope.upcoming),
            AppointmentsTab(scope: AppointmentScope.past),
          ],
        ),
      ),
    );
  }
}

class AppointmentsTab extends ConsumerStatefulWidget {
  const AppointmentsTab({super.key, required this.scope});

  final AppointmentScope scope;

  @override
  ConsumerState<AppointmentsTab> createState() => _AppointmentsTabState();
}

class _AppointmentsTabState extends ConsumerState<AppointmentsTab> {
  final _scroll = ScrollController();

  bool get _upcoming => widget.scope == AppointmentScope.upcoming;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.hasClients && _scroll.position.extentAfter < 400) {
        _controller.loadMore();
      }
    });
  }

  AppointmentsListController get _controller => ref.read(
        (_upcoming ? upcomingAppointmentsProvider : pastAppointmentsProvider).notifier,
      );

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _cancel(Appointment a) async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('لغو نوبت'),
        content: const Text('آیا از لغو این نوبت مطمئن هستید؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('خیر'),
          ),
          TextButton(
            key: const Key('confirmCancel'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('بله، لغو شود'),
          ),
        ],
      ),
    );
    if (sure != true) return;
    final error = await _controller.cancel(a.id);
    if (error != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  void _resume(Appointment a) {
    ref.read(bookingProvider.notifier).resume(a);
    context.push(Routes.booking);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(_upcoming ? upcomingAppointmentsProvider : pastAppointmentsProvider);

    return RefreshIndicator(
      onRefresh: _controller.refresh,
      child: _body(state),
    );
  }

  Widget _body(AppointmentsListState state) {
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
              key: const Key('appointmentsRetry'),
              onPressed: _controller.refresh,
              child: const Text('تلاش دوباره'),
            ),
          ],
        );
      } else {
        child = Text(_upcoming ? 'نوبت آینده‌ای ندارید.' : 'نوبت گذشته‌ای ندارید.');
      }
      return ListView(
        controller: _scroll,
        physics: physics,
        children: [const SizedBox(height: 120), Center(child: child)],
      );
    }

    return ListView.builder(
      controller: _scroll,
      physics: physics,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: state.items.length + 1,
      itemBuilder: (context, i) {
        if (i < state.items.length) {
          final a = state.items[i];
          return _AppointmentCard(
            key: Key('appointment-${a.id}'),
            appointment: a,
            showActions: _upcoming,
            cancelling: state.cancellingId == a.id,
            onCancel: () => _cancel(a),
            onResume: () => _resume(a),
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
                  onPressed: _controller.retryLoadMore,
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

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({
    super.key,
    required this.appointment,
    required this.showActions,
    required this.cancelling,
    required this.onCancel,
    required this.onResume,
  });

  final Appointment appointment;
  final bool showActions;
  final bool cancelling;
  final VoidCallback onCancel;
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = appointment;
    final date = localDateOf(a.startsAt);
    final doctor = a.doctor;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(doctor?.displayName ?? 'پزشک', style: theme.textTheme.titleMedium),
                ),
                Text(appointmentStatusLabel(a.status), key: Key('status-${a.id}')),
              ],
            ),
            if (doctor?.specialty != null) Text(doctor!.specialty!),
            const SizedBox(height: 4),
            Text(
              '${weekdayName(date)} ${formatJalali(apiDateToJalali(date))}، '
              'ساعت ${toPersianDigits(localTimeOf(a.startsAt))}',
            ),
            if (showActions && a.status == 'pending')
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(
                  key: Key('resume-${a.id}'),
                  onPressed: onResume,
                  child: const Text('ادامه‌ی تأیید'),
                ),
              ),
            if (showActions && a.status == 'confirmed')
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  key: Key('cancel-${a.id}'),
                  onPressed: cancelling ? null : onCancel,
                  child: Text(cancelling ? 'در حال لغو…' : 'لغو نوبت'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
