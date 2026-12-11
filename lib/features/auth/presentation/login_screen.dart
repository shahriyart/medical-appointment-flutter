import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/digits.dart';
import '../application/login_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phone = TextEditingController();
  final _code = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  String _clock(int seconds) => toPersianDigits(
        '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}',
      );

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginProvider);
    final controller = ref.read(loginProvider.notifier);
    final isPhone = state.step == LoginStep.phone;

    return Scaffold(
      appBar: AppBar(title: const Text('ورود')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isPhone)
                    ..._phoneStep(state, controller)
                  else
                    ..._codeStep(state, controller),
                  if (state.error != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Text(
                        state.error!,
                        key: const Key('loginError'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _phoneStep(LoginState state, LoginController controller) {
    return [
      TextField(
        key: const Key('phoneField'),
        controller: _phone,
        keyboardType: TextInputType.phone,
        textDirection: TextDirection.ltr,
        autofillHints: const [AutofillHints.telephoneNumber],
        inputFormatters: const [EnglishDigitsFormatter()],
        decoration: const InputDecoration(
          labelText: 'شماره موبایل',
          hintText: '09123456789',
        ),
        onSubmitted: controller.sendCode,
      ),
      const SizedBox(height: 16),
      FilledButton(
        key: const Key('sendButton'),
        onPressed: state.busy ? null : () => controller.sendCode(_phone.text),
        child: Text(state.busy ? 'در حال ارسال…' : 'ارسال کد'),
      ),
      if (state.resendIn > 0)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            'ارسال دوباره تا ${_clock(state.resendIn)} دیگر',
            textAlign: TextAlign.center,
          ),
        ),
      TextButton(
        onPressed: state.busy
            ? null
            : () {
                _code.clear();
                controller.enterExistingCode(_phone.text);
              },
        child: const Text('کد را دریافت کرده‌ام'),
      ),
    ];
  }

  List<Widget> _codeStep(LoginState state, LoginController controller) {
    final canVerify =
        !state.busy && !state.codeExpired && state.verifyBlockedIn == 0;
    return [
      Text(
        'کد ارسال‌شده به ${toPersianDigits(state.phone)} را وارد کنید.',
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 16),
      TextField(
        key: const Key('codeField'),
        controller: _code,
        autofocus: true,
        keyboardType: TextInputType.number,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
        autofillHints: const [AutofillHints.oneTimeCode],
        inputFormatters: [
          const EnglishDigitsFormatter(),
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(otpLength),
        ],
        decoration: const InputDecoration(labelText: 'کد تأیید'),
        onSubmitted: controller.verify,
      ),
      const SizedBox(height: 8),
      if (state.expiresIn != null)
        Text(
          state.codeExpired
              ? 'کد منقضی شد؛ کد جدید بگیرید.'
              : 'اعتبار کد: ${_clock(state.expiresIn!)}',
          textAlign: TextAlign.center,
        ),
      const SizedBox(height: 16),
      FilledButton(
        key: const Key('verifyButton'),
        onPressed: canVerify ? () => controller.verify(_code.text) : null,
        child: Text(
          state.verifyBlockedIn > 0
              ? 'تلاش دوباره تا ${_clock(state.verifyBlockedIn)}'
              : 'ورود',
        ),
      ),
      TextButton(
        key: const Key('resendButton'),
        onPressed: state.busy || state.resendIn > 0
            ? null
            : () {
                _code.clear();
                controller.resend();
              },
        child: Text(
          state.resendIn > 0
              ? 'ارسال مجدد (${_clock(state.resendIn)})'
              : 'ارسال مجدد کد',
        ),
      ),
      TextButton(
        onPressed: state.busy ? null : controller.editPhone,
        child: const Text('تغییر شماره'),
      ),
    ];
  }
}
