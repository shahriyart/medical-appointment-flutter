import 'package:freezed_annotation/freezed_annotation.dart';

part 'doctor_models.freezed.dart';
part 'doctor_models.g.dart';

@freezed
abstract class Doctor with _$Doctor {
  const Doctor._();

  const factory Doctor({
    required int id,
    String? name,
    required String specialty,
    String? clinicName,
    String? clinicAddress,

    /// ریال
    int? consultationFee,

    /// فقط در `GET /doctors/{id}`
    String? bio,

    /// آدرس کامل عکس؛ null یعنی عکسی ثبت نشده
    String? photoUrl,
  }) = _Doctor;

  factory Doctor.fromJson(Map<String, dynamic> json) => _$DoctorFromJson(json);

  String get displayName =>
      (name?.trim().isNotEmpty ?? false) ? name!.trim() : 'بدون نام';
}

@freezed
abstract class DoctorPage with _$DoctorPage {
  const factory DoctorPage({
    required List<Doctor> items,
    required int currentPage,
    required int lastPage,
  }) = _DoctorPage;
}
