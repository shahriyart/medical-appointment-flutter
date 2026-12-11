import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../data/doctor_models.dart';
import 'doctor_avatar.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor, required this.onTap});

  final Doctor doctor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fee = doctor.consultationFee;
    final clinic = doctor.clinicName;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Row(
                children: [
                  DoctorAvatar(name: doctor.displayName, photoUrl: doctor.photoUrl),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(doctor.displayName, style: theme.textTheme.titleMedium),
                        Text(
                          doctor.specialty,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: theme.colorScheme.primary),
                        ),
                        if (clinic != null && clinic.isNotEmpty)
                          Row(
                            children: [
                              const Icon(Icons.place_outlined, size: 14),
                              const SizedBox(width: 4),
                              Expanded(child: Text(clinic, style: theme.textTheme.bodySmall)),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                children: [
                  Expanded(
                    child: fee == null
                        ? const SizedBox.shrink()
                        : Text('ویزیت: ${formatRial(fee)}', style: theme.textTheme.bodySmall),
                  ),
                  FilledButton.tonal(
                    key: Key('book-${doctor.id}'),
                    onPressed: onTap,
                    child: const Text('رزرو'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
