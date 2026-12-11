import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/network/dio_provider.dart';
import 'doctor_models.dart';

const doctorsPageSize = 20;

class DoctorsApi {
  const DoctorsApi(this._dio);

  final Dio _dio;

  Future<DoctorPage> list({String? q, String? specialty, int page = 1}) =>
      guardApi(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          '/doctors',
          queryParameters: {
            'q': ?q,
            'specialty': ?specialty,
            'page': page,
            'per_page': doctorsPageSize,
          },
        );
        final body = r.data!;
        final meta = body['meta'] as Map<String, dynamic>;
        return DoctorPage(
          items: [
            for (final j in body['data'] as List)
              Doctor.fromJson(j as Map<String, dynamic>),
          ],
          currentPage: meta['current_page'] as int,
          lastPage: meta['last_page'] as int,
        );
      });

  Future<Doctor> detail(int id) => guardApi(() async {
        final r = await _dio.get<Map<String, dynamic>>('/doctors/$id');
        return Doctor.fromJson(r.data!['data'] as Map<String, dynamic>);
      });

  Future<List<String>> specialties() => guardApi(() async {
        final r = await _dio.get<Map<String, dynamic>>('/doctors/specialties');
        return [for (final s in r.data!['data'] as List) '$s'];
      });
}

final doctorsApiProvider =
    Provider<DoctorsApi>((ref) => DoctorsApi(ref.watch(dioProvider)));
