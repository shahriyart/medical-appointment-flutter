import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../../core/clock.dart';
import '../../../core/utils/digits.dart';
import '../../../core/utils/jalali_dates.dart';
import '../../auth/application/session_controller.dart';
import '../application/profile_controller.dart';
import '../data/profile_models.dart';
import 'jalali_date_field.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _form = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _nationalCode = TextEditingController();
  JalaliDateValue _birth = const JalaliDateValue();
  String? _birthError;
  String? _gender;

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _nationalCode.dispose();
    super.dispose();
  }

  void _submit() {
    final date = _birth.date;
    String? birthError;
    if (!_birth.isEmpty && date == null) {
      birthError = 'روز، ماه و سال را کامل کنید.';
    } else if (date != null && !isValidBirthDate(date, ref.read(clockProvider)())) {
      birthError = 'تاریخ تولد معتبر نیست.';
    }
    setState(() => _birthError = birthError);
    if (!_form.currentState!.validate() || birthError != null) return;

    final code = _nationalCode.text.trim();
    ref.read(profileFormProvider.notifier).save(
          ProfileUpdate(
            firstName: _firstName.text.trim(),
            lastName: _lastName.text.trim(),
            birthDate: date == null ? null : jalaliToApiDate(date),
            gender: _gender,
            nationalCode: code.isEmpty ? null : code,
          ),
        );
  }

  String? _required(String? v, String message) =>
      (v == null || v.trim().isEmpty) ? message : null;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileFormProvider);
    String? serverError(String field) => state.fieldErrors[field]?.firstOrNull;
    final currentYear = Jalali.fromDateTime(ref.read(clockProvider)()).year;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تکمیل پروفایل'),
        actions: [
          IconButton(
            tooltip: 'خروج',
            icon: const Icon(Icons.logout),
            onPressed: ref.read(sessionProvider.notifier).signOut,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      key: const Key('firstName'),
                      controller: _firstName,
                      maxLength: 100,
                      decoration: InputDecoration(
                        labelText: 'نام',
                        counterText: '',
                        errorText: serverError('first_name'),
                      ),
                      validator: (v) => _required(v, 'نام الزامی است.'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('lastName'),
                      controller: _lastName,
                      maxLength: 100,
                      decoration: InputDecoration(
                        labelText: 'نام خانوادگی',
                        counterText: '',
                        errorText: serverError('last_name'),
                      ),
                      validator: (v) => _required(v, 'نام خانوادگی الزامی است.'),
                    ),
                    const SizedBox(height: 8),
                    JalaliDateField(
                      value: _birth,
                      currentYear: currentYear,
                      errorText: _birthError ?? serverError('birth_date'),
                      onChanged: (v) => setState(() {
                        _birth = v;
                        _birthError = null;
                      }),
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<String>(
                      emptySelectionAllowed: true,
                      segments: const [
                        ButtonSegment(value: 'female', label: Text('زن')),
                        ButtonSegment(value: 'male', label: Text('مرد')),
                      ],
                      selected: {?_gender},
                      onSelectionChanged: (s) =>
                          setState(() => _gender = s.firstOrNull),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('nationalCode'),
                      controller: _nationalCode,
                      keyboardType: TextInputType.number,
                      textDirection: TextDirection.ltr,
                      inputFormatters: [
                        const EnglishDigitsFormatter(),
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      decoration: InputDecoration(
                        labelText: 'کد ملی (اختیاری)',
                        errorText: serverError('national_code'),
                      ),
                      validator: (v) => (v ?? '').isEmpty || v!.length == 10
                          ? null
                          : 'کد ملی باید ۱۰ رقم باشد.',
                    ),
                    const SizedBox(height: 24),
                    if (state.error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          state.error!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    FilledButton(
                      key: const Key('saveProfile'),
                      onPressed: state.busy ? null : _submit,
                      child: Text(state.busy ? 'در حال ذخیره…' : 'ذخیره'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
