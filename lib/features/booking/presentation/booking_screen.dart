import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/clock.dart';
import '../../../core/utils/digits.dart';
import '../../../core/utils/jalali_dates.dart';
import '../../../core/utils/local_time.dart';
import '../../../router/routes.dart';
import '../../home/home_controller.dart';
import '../application/booking_controller.dart';

/// بعد از hold: شمارش معکوس، تأیید یا انصراف؛ بعد از تأیید: پیام موفقیت.
class BookingScreen extends ConsumerStatefulWidget {
  const BookingScreen({super.key});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _mmss(Duration d) {
    final s = d.inSeconds < 0 ? 0 : d.inSeconds;
    return toPersianDigits('${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookingProvider);
    final controller = ref.read(bookingProvider.notifier);
    final active = state.active;

    if (active == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('رزرو نوبت')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('رزرو فعالی وجود ندارد.'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.go(Routes.home),
                child: const Text('صفحه‌ی اصلی'),
              ),
            ],
          ),
        ),
      );
    }

    final a = active.appointment;
    final date = formatJalali(apiDateToJalali(localDateOf(a.startsAt)));
    final time = toPersianDigits(localTimeOf(a.startsAt));
    final summary = [
      Text(active.doctorName, style: Theme.of(context).textTheme.titleLarge),
      if (active.specialty != null) Text(active.specialty!),
      const SizedBox(height: 8),
      Text('$date، ساعت $time'),
    ];

    if (state.confirmed) {
      return Scaffold(
        appBar: AppBar(title: const Text('نوبت ثبت شد'), automaticallyImplyLeading: false),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.check_circle, size: 64, color: Colors.green),
              const SizedBox(height: 16),
              const Text('نوبت شما ثبت شد.', textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ...summary,
              const SizedBox(height: 24),
              FilledButton(
                key: const Key('doneButton'),
                onPressed: () {
                  controller.clear();
                  ref.read(homeTabProvider.notifier).select(1);
                  context.go(Routes.home);
                },
                child: const Text('پایان'),
              ),
            ],
          ),
        ),
      );
    }

    final expiresAt = a.holdExpiresAt;
    final remaining = expiresAt?.difference(ref.read(clockProvider)());
    final expired = state.holdExpired || (remaining != null && remaining <= Duration.zero);

    return Scaffold(
      appBar: AppBar(title: const Text('تأیید نوبت')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...summary,
            const SizedBox(height: 24),
            if (expired)
              const Text(
                'مهلت رزرو موقت تمام شد. دوباره نوبت بگیرید.',
                key: Key('expiredText'),
                textAlign: TextAlign.center,
              )
            else if (remaining != null)
              Text(
                'مهلت تأیید: ${_mmss(remaining)}',
                key: const Key('countdown'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            if (state.error != null && !state.holdExpired)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  state.error!,
                  key: const Key('bookingError'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const Spacer(),
            if (expired)
              FilledButton(
                key: const Key('backToSlots'),
                onPressed: () {
                  controller.clear();
                  context.pop();
                },
                child: const Text('انتخاب زمان دیگر'),
              )
            else ...[
              FilledButton(
                key: const Key('confirmButton'),
                onPressed: state.busy ? null : controller.confirm,
                child: Text(state.busy ? 'لطفاً صبر کنید…' : 'تأیید نوبت'),
              ),
              TextButton(
                key: const Key('cancelHoldButton'),
                onPressed: state.busy
                    ? null
                    : () async {
                        if (await controller.cancelHold() && context.mounted) {
                          context.pop();
                        }
                      },
                child: const Text('انصراف'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
