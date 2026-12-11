import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_failure.freezed.dart';

const networkErrorMessage = 'اتصال برقرار نشد؛ VPN را خاموش کنید';
const _fallbackMessage = 'درخواست انجام نشد. دوباره تلاش کنید.';
const _defaultRetryAfter = 60;

@freezed
sealed class ApiFailure with _$ApiFailure implements Exception {
  const ApiFailure._();

  const factory ApiFailure.network() = NetworkFailure;
  const factory ApiFailure.unauthorized() = UnauthorizedFailure;
  const factory ApiFailure.validation(Map<String, List<String>> errors) =
      ValidationFailure;
  const factory ApiFailure.rateLimited(int retryAfter, String serverMessage) =
      RateLimitedFailure;

  /// 502: ارسال پیامک ناموفق
  const factory ApiFailure.smsFailed(String serverMessage) = SmsFailure;
  const factory ApiFailure.server(
    int? status,
    String serverMessage, {
    String? code,
  }) = ServerFailure;

  String get message => switch (this) {
        NetworkFailure() => networkErrorMessage,
        UnauthorizedFailure() => 'ابتدا وارد حساب شوید.',
        ValidationFailure(:final errors) =>
          errors.values.expand((e) => e).firstOrNull ??
              'داده‌های ورودی معتبر نیستند.',
        RateLimitedFailure(:final serverMessage) => serverMessage,
        SmsFailure(:final serverMessage) => serverMessage,
        ServerFailure(:final serverMessage) => serverMessage,
      };

  static ApiFailure fromDio(DioException e) {
    final response = e.response;
    // بدون پاسخ HTTP یعنی مشکل اتصال (timeout، DNS، TLS، CORS)
    if (response == null) return const ApiFailure.network();

    final status = response.statusCode;
    final data = response.data;
    final body = data is Map ? data : const <dynamic, dynamic>{};
    final message = body['message'] is String ? body['message'] as String : null;

    switch (status) {
      case 401:
        return const ApiFailure.unauthorized();
      case 422 when body['errors'] is Map:
        return ApiFailure.validation({
          for (final entry in (body['errors'] as Map).entries)
            '${entry.key}': [for (final m in entry.value as List) '$m'],
        });
      case 429:
        // در وب ممکن است هدر به‌خاطر CORS دیده نشود؛ بدنه‌ی OTP هم retry_after دارد
        final retry = int.tryParse(response.headers.value('retry-after') ?? '') ??
            (body['retry_after'] as num?)?.toInt() ??
            _defaultRetryAfter;
        return ApiFailure.rateLimited(
          retry,
          message ?? 'تعداد درخواست‌ها زیاد است. کمی بعد دوباره تلاش کنید.',
        );
      case 502:
        return ApiFailure.smsFailed(
          message ?? 'ارسال پیامک ناموفق بود. دوباره تلاش کنید.',
        );
      default:
        return ApiFailure.server(
          status,
          message ?? _fallbackMessage,
          code: body['code'] is String ? body['code'] as String : null,
        );
    }
  }
}

/// همه‌ی خطاهای dio و parse را به [ApiFailure] تبدیل می‌کند.
Future<T> guardApi<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    throw ApiFailure.fromDio(e);
  } on TypeError {
    // مثلاً صفحه‌ی HTML به‌جای JSON
    throw const ApiFailure.server(null, 'پاسخ سرور نامعتبر بود.');
  }
}
