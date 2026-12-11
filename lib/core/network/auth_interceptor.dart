import 'package:dio/dio.dart';

import '../storage/token_storage.dart';
import 'auth_events.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage, this._events);

  final TokenStorage _storage;
  final AuthEvents _events;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.read();
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final sent = err.requestOptions.headers['Authorization'];
    if (err.response?.statusCode == 401 && sent != null) {
      final current = await _storage.read();
      // پاسخ دیرهنگامِ یک token قدیمی نباید session جدید را ببندد
      if (current != null && sent == 'Bearer $current') {
        await _storage.clear();
        _events.unauthorized();
      }
    }
    handler.next(err);
  }
}
