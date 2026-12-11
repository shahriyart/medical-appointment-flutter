import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/network/dio_provider.dart';
import 'profile_models.dart';

class ProfileApi {
  const ProfileApi(this._dio);

  final Dio _dio;

  Future<PatientProfile> update(ProfileUpdate update) => guardApi(() async {
        final r = await _dio.patch<Map<String, dynamic>>(
          '/patient/profile',
          data: update.toJson(),
        );
        return PatientProfile.fromJson(
          r.data!['profile'] as Map<String, dynamic>,
        );
      });
}

final profileApiProvider =
    Provider<ProfileApi>((ref) => ProfileApi(ref.watch(dioProvider)));
