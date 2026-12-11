import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'fakes.dart';

Map<String, Object?> doctorJson(
  int id, {
  String? name,
  String specialty = 'general',
  int? fee,
  String? bio,
  String? photo,
}) =>
    {
      'id': id,
      'name': name ?? 'پزشک $id',
      'specialty': specialty,
      'clinic_name': null,
      'clinic_address': null,
      'consultation_fee': fee,
      'photo_url': photo,
      'bio': ?bio,
    };

ResponseBody doctorsPage(List<int> ids, {int page = 1, int last = 1}) => json({
      'data': [for (final id in ids) doctorJson(id)],
      'meta': {'current_page': page, 'last_page': last, 'per_page': 20, 'total': ids.length},
    });

/// درخواست‌هایی که `specialty` آن‌ها در [gates] باشد تا باز شدن gate منتظر می‌مانند.
class GatedAdapter extends FakeAdapter {
  GatedAdapter(super.handler);

  final gates = <String, Completer<void>>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final gate = gates[options.queryParameters['specialty']];
    if (gate != null) await gate.future;
    return super.fetch(options, requestStream, cancelFuture);
  }
}
