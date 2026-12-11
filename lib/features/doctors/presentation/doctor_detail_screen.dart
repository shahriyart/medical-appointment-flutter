import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/clock.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/utils/digits.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/jalali_dates.dart';
import '../../../core/utils/local_time.dart';
import '../../../router/routes.dart';
import '../../booking/application/booking_controller.dart';
import '../../booking/data/booking_models.dart';
import '../application/doctors_controller.dart';
import '../data/doctor_models.dart';
import 'doctor_avatar.dart';

/// اطلاعات پزشک + انتخاب روز و ساعت + دکمه‌ی ثابت «رزرو موقت» در یک صفحه.
class DoctorDetailScreen extends ConsumerStatefulWidget {
  const DoctorDetailScreen({super.key, required this.id});

  final int id;

  @override
  ConsumerState<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends ConsumerState<DoctorDetailScreen> {
  String? _date;
  String? _startsAt;

  Future<void> _hold(Doctor doctor, Slot slot) async {
    final ok = await ref.read(bookingProvider.notifier).hold(
          doctorId: doctor.id,
          doctorName: doctor.displayName,
          specialty: doctor.specialty,
          slot: slot,
        );
    if (!mounted || !ok) return;
    // در شکست، انتخاب می‌ماند: اگر اسلات گرفته شده باشد فهرست دوباره‌خوانده
    // می‌شود و خودش ناپدید می‌شود؛ اگر خطای شبکه بوده، تلاش دوباره همان کلید را می‌فرستد.
    await context.push(Routes.booking);
    if (mounted) {
      setState(() => _startsAt = null);
      ref.invalidate(slotsProvider(widget.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final doctor = ref.watch(doctorDetailProvider(widget.id));
    return Scaffold(
      appBar: AppBar(title: const Text('پزشک')),
      body: doctor.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorView(
          message: e is ApiFailure ? e.message : 'درخواست انجام نشد.',
          onRetry: () => ref.invalidate(doctorDetailProvider(widget.id)),
        ),
        data: _body,
      ),
    );
  }

  Widget _body(Doctor d) {
    final theme = Theme.of(context);
    final slots = ref.watch(slotsProvider(widget.id));
    final booking = ref.watch(bookingProvider);
    final selected = (slots.value ?? const <Slot>[])
        .where((s) => s.startsAt == _startsAt)
        .firstOrNull;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  DoctorAvatar(name: d.displayName, photoUrl: d.photoUrl, radius: 36),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d.displayName, style: theme.textTheme.headlineSmall),
                        Text(
                          d.specialty,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.primary),
                        ),
                        if (d.clinicName?.isNotEmpty ?? false) Text(d.clinicName!),
                      ],
                    ),
                  ),
                ],
              ),
              if (d.clinicAddress?.isNotEmpty ?? false) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 18),
                    const SizedBox(width: 6),
                    Expanded(child: Text(d.clinicAddress!)),
                  ],
                ),
              ],
              if (d.consultationFee != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('ویزیت: ${formatRial(d.consultationFee!)}'),
                ),
              ],
              if (d.bio?.isNotEmpty ?? false) ...[
                const SizedBox(height: 16),
                Text('درباره‌ی پزشک', style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(d.bio!),
              ],
              const SizedBox(height: 24),
              Text('انتخاب روز و ساعت', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              slots.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (e, _) => _ErrorView(
                  message: e is ApiFailure ? e.message : 'درخواست انجام نشد.',
                  retryKey: const Key('slotsRetry'),
                  onRetry: () => ref.invalidate(slotsProvider(widget.id)),
                ),
                data: _picker,
              ),
            ],
          ),
        ),
        Material(
          elevation: 8,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (booking.error != null && !booking.busy)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        booking.error!,
                        key: const Key('bookingError'),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                  FilledButton(
                    key: const Key('holdButton'),
                    onPressed: selected == null || booking.busy ? null : () => _hold(d, selected),
                    child: Text(
                      booking.busy
                          ? 'در حال رزرو…'
                          : selected == null
                              ? 'یک ساعت انتخاب کنید'
                              : 'رزرو موقت (۱۰ دقیقه)',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _picker(List<Slot> all) {
    if (all.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('در ۱۴ روز آینده نوبت خالی وجود ندارد.'),
      );
    }
    final byDate = <String, List<Slot>>{};
    for (final s in all) {
      byDate.putIfAbsent(s.date, () => []).add(s);
    }
    final dates = byDate.keys.toList()..sort();
    final date = byDate.containsKey(_date) ? _date! : dates.first;
    final now = ref.read(clockProvider)();
    final today = apiDateOf(now);
    final tomorrow = apiDateOf(DateTime(now.year, now.month, now.day + 1));
    final booking = ref.read(bookingProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final d in dates)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    key: Key('day-$d'),
                    selected: d == date,
                    label: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(d == today ? 'امروز' : d == tomorrow ? 'فردا' : weekdayName(d)),
                        Text(
                          '${toPersianDigits(apiDateToJalali(d).day)} '
                          '${jalaliMonthNames[apiDateToJalali(d).month - 1]}',
                        ),
                        Text(
                          '${toPersianDigits(byDate[d]!.length)} نوبت',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                    onSelected: (_) {
                      ref.read(bookingProvider.notifier).clearError();
                      setState(() {
                        _date = d;
                        _startsAt = null;
                      });
                    },
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(formatJalali(apiDateToJalali(date))),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in byDate[date]!)
              ChoiceChip(
                key: Key('slot-${s.startsAt}'),
                selected: s.startsAt == _startsAt,
                label: Text(toPersianDigits(localTimeOf(s.startsAt))),
                onSelected: booking.busy
                    ? null
                    : (_) {
                        ref.read(bookingProvider.notifier).clearError();
                        setState(() => _startsAt = s.startsAt);
                      },
              ),
          ],
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry, this.retryKey});

  final String message;
  final VoidCallback onRetry;
  final Key? retryKey;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(key: retryKey, onPressed: onRetry, child: const Text('تلاش دوباره')),
          ],
        ),
      ),
    );
  }
}
