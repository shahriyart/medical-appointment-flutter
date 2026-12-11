import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:medical_appointment_app/core/storage/token_storage.dart';

typedef Handler = ResponseBody Function(RequestOptions options);

/// dio واقعی (با interceptorها) اجرا می‌شود؛ فقط لایه‌ی شبکه جعلی است.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.handler);

  Handler handler;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(
  Object body, {
  int status = 200,
  Map<String, String> headers = const {},
}) =>
    ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        for (final h in headers.entries) h.key: [h.value],
      },
    );

Never offline(RequestOptions options) => throw DioException.connectionError(
      requestOptions: options,
      reason: 'offline',
    );

class MemoryTokenStorage implements TokenStorage {
  MemoryTokenStorage([this.token]);

  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String value) async => token = value;

  @override
  Future<void> clear() async => token = null;
}

Map<String, Object> userJson({bool completed = false, String role = 'patient'}) =>
    {
      'id': 1,
      'name': completed ? 'علی احمدی' : '',
      'phone': '09123456789',
      'role': role,
      'profile_completed': completed,
    };

const sendOk = {'message': 'ok', 'expires_in': 120, 'resend_in': 60};
