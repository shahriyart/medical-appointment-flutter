import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/network/dio_provider.dart';
import 'auth_models.dart';

class AuthApi {
  const AuthApi(this._dio);

  final Dio _dio;

  Future<OtpSendResult> sendOtp(String phone) => guardApi(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          '/auth/otp/send',
          data: {'phone': phone},
        );
        return OtpSendResult.fromJson(r.data!);
      });

  Future<LoginResult> verifyOtp(String phone, String code) =>
      guardApi(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          '/auth/otp/verify',
          data: {
            'phone': phone,
            'code': code,
            'device_name': kIsWeb ? 'web' : defaultTargetPlatform.name,
          },
        );
        return LoginResult.fromJson(r.data!);
      });

  Future<AppUser> me() => guardApi(() async {
        final r = await _dio.get<Map<String, dynamic>>('/auth/me');
        return AppUser.fromJson(r.data!['user'] as Map<String, dynamic>);
      });

  Future<void> logout() =>
      guardApi(() async => _dio.post<void>('/auth/logout'));
}

final authApiProvider =
    Provider<AuthApi>((ref) => AuthApi(ref.watch(dioProvider)));
