import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/network/dio_provider.dart';
import 'booking_models.dart';

/// کلید `Idempotency-Key`: ۳۲ حرف از `[a-z0-9]` (سرور ۸ تا ۶۴ کاراکتر می‌پذیرد).
String newIdempotencyKey([Random? random]) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final r = random ?? Random.secure();
  return List.generate(32, (_) => chars[r.nextInt(chars.length)]).join();
}

class BookingApi {
  const BookingApi(this._dio);

  final Dio _dio;

  Future<List<Slot>> slots(int doctorId, {required String from, required String to}) =>
      guardApi(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          '/doctors/$doctorId/slots',
          queryParameters: {'from': from, 'to': to},
        );
        return [
          for (final j in r.data!['data'] as List)
            Slot.fromJson(j as Map<String, dynamic>),
        ];
      });

  Future<Appointment> hold({
    required int doctorId,
    required String startsAt,
    required String idempotencyKey,
  }) =>
      guardApi(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          '/appointments/hold',
          data: {'doctor_id': doctorId, 'starts_at': startsAt},
          options: Options(headers: {'Idempotency-Key': idempotencyKey}),
        );
        return Appointment.fromJson(r.data!['data'] as Map<String, dynamic>);
      });

  /// [scope]: `upcoming` (فعال، صعودی) یا `past` (پایان‌یافته، نزولی)
  Future<AppointmentPage> mine({required String scope, int page = 1, int perPage = 20}) =>
      guardApi(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          '/appointments/mine',
          queryParameters: {'scope': scope, 'page': page, 'per_page': perPage},
        );
        final meta = r.data!['meta'] as Map<String, dynamic>;
        return AppointmentPage(
          items: [
            for (final j in r.data!['data'] as List)
              Appointment.fromJson(j as Map<String, dynamic>),
          ],
          currentPage: meta['current_page'] as int,
          lastPage: meta['last_page'] as int,
        );
      });

  Future<Appointment> confirm(int id) => _act(id, 'confirm');

  Future<Appointment> cancel(int id) => _act(id, 'cancel');

  Future<Appointment> _act(int id, String action) => guardApi(() async {
        final r = await _dio.post<Map<String, dynamic>>('/appointments/$id/$action');
        return Appointment.fromJson(r.data!['data'] as Map<String, dynamic>);
      });
}

final bookingApiProvider =
    Provider<BookingApi>((ref) => BookingApi(ref.watch(dioProvider)));
