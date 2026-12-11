import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/utils/digits.dart';
import '../../../core/utils/jalali_dates.dart';
import '../../../core/utils/local_time.dart';
import '../../../router/routes.dart';
import '../../doctors/application/doctors_controller.dart';
import '../application/booking_controller.dart';
import '../data/booking_models.dart';

class SlotsScreen extends ConsumerStatefulWidget {
  const SlotsScreen({super.key, required this.doctorId});

  final int doctorId;

  @override
  ConsumerState<SlotsScreen> createState() => _SlotsScreenState();
}

class _SlotsScreenState extends ConsumerState<SlotsScreen> {
  String? _date;
  String? _startsAt;

  Future<void> _hold(Slot slot) async {
    final doctor = ref.read(doctorDetailProvider(widget.doctorId)).value;
    final ok = await ref.read(bookingProvider.notifier).hold(
          doctorId: widget.doctorId,
          doctorName: doctor?.displayName ?? 'پزشک',
          specialty: doctor?.specialty,
          slot: slot,
        );
    if (!mounted) return;
    if (ok) {
      await context.push(Routes.booking);
      // برگشت از صفحه‌ی رزرو: وضعیت اسلات‌ها عوض شده است
      if (mounted) {
        setState(() => _startsAt = null);
        ref.invalidate(slotsProvider(widget.doctorId));
      }
    }
    // در شکست، انتخاب می‌ماند: اگر اسلات گرفته شده باشد فهرست دوباره‌خوانده
    // می‌شود و خودش ناپدید می‌شود؛ اگر خطای شبکه بوده، تلاش دوباره همان کلید را می‌فرستد.
  }

  @override
  Widget build(BuildContext context) {
    final slots = ref.watch(slotsProvider(widget.doctorId));
    final booking = ref.watch(bookingProvider);
    final doctor = ref.watch(doctorDetailProvider(widget.doctorId)).value;

    return Scaffold(
      appBar: AppBar(title: Text(doctor?.displayName ?? 'انتخاب نوبت')),
      body: slots.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(e is ApiFailure ? e.message : 'درخواست انجام نشد.', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton(
                  key: const Key('slotsRetry'),
                  onPressed: () => ref.invalidate(slotsProvider(widget.doctorId)),
                  child: const Text('تلاش دوباره'),
                ),
              ],
            ),
          ),
        ),
        data: (all) => _content(all, booking),
      ),
    );
  }

  Widget _content(List<Slot> all, BookingState booking) {
    if (all.isEmpty) {
      return const Center(child: Text('در ۱۴ روز آینده نوبت خالی وجود ندارد.'));
    }
    final byDate = <String, List<Slot>>{};
    for (final s in all) {
      byDate.putIfAbsent(s.date, () => []).add(s);
    }
    final dates = byDate.keys.toList()..sort();
    final date = byDate.containsKey(_date) ? _date! : dates.first;
    final daySlots = byDate[date]!;
    final selected = daySlots.where((s) => s.startsAt == _startsAt).firstOrNull;

    return Column(
      children: [
        SizedBox(
          height: 84,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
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
                        Text(weekdayName(d)),
                        Text(
                          '${toPersianDigits(apiDateToJalali(d).day)} '
                          '${jalaliMonthNames[apiDateToJalali(d).month - 1]}',
                        ),
                      ],
                    ),
                    onSelected: (_) => setState(() {
                      _date = d;
                      _startsAt = null;
                    }),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(formatJalali(apiDateToJalali(date))),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in daySlots)
                  ChoiceChip(
                    key: Key('slot-${s.startsAt}'),
                    selected: s.startsAt == _startsAt,
                    label: Text(toPersianDigits(localTimeOf(s.startsAt))),
                    onSelected: booking.busy
                        ? null
                        : (_) => setState(() => _startsAt = s.startsAt),
                  ),
              ],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (booking.error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      booking.error!,
                      key: const Key('bookingError'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Theme.of(context).colorScheme.error),
                    ),
                  ),
                FilledButton(
                  key: const Key('holdButton'),
                  onPressed: selected == null || booking.busy ? null : () => _hold(selected),
                  child: Text(booking.busy ? 'در حال رزرو…' : 'رزرو موقت (۱۰ دقیقه)'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
