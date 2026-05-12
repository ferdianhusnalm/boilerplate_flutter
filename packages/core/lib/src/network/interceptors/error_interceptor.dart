import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../error/exceptions.dart';
import '../../utils/logger.dart';

@lazySingleton
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.e('API Error: ${err.message}',
        error: err, stackTrace: err.stackTrace);

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        throw const NetworkException(
            message: 'Connection timed out. Please check your internet.');

      case DioExceptionType.connectionError:
        throw const NetworkException(message: 'No internet connection.');

      case DioExceptionType.badResponse:
        _handleBadResponse(err);

      case DioExceptionType.cancel:
        throw const NetworkException(message: 'Request was cancelled.');

      case DioExceptionType.unknown:
        if (err.message?.contains('SocketException') ?? false) {
          throw const NetworkException(message: 'No internet connection.');
        }
        throw ServerException(
          message: err.message ?? 'An unexpected error occurred.',
          statusCode: 500,
        );

      case DioExceptionType.badCertificate:
        throw const NetworkException(message: 'Bad certificate.');
    }

    handler.next(err);
  }

  void _handleBadResponse(DioException err) {
    final statusCode = err.response?.statusCode ?? 500;
    final data = err.response?.data;
    final message = _extractErrorMessage(data) ?? _defaultMessage(statusCode);

    switch (statusCode) {
      case 400:
        throw ServerException(message: message, statusCode: statusCode);
      case 401:
        throw ServerException(
            message: 'Unauthorized. Please login again.',
            statusCode: statusCode);
      case 403:
        throw ServerException(
            message: 'You don\'t have permission to access this.',
            statusCode: statusCode);
      case 404:
        throw ServerException(
            message: 'Resource not found.', statusCode: statusCode);
      case 422:
        throw ServerException(message: message, statusCode: statusCode);
      case 429:
        throw ServerException(
            message: 'Too many requests. Please slow down.',
            statusCode: statusCode);
      case >= 500:
        throw ServerException(
            message: 'Internal server error. Please try again later.',
            statusCode: statusCode);
      default:
        throw ServerException(message: message, statusCode: statusCode);
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] as String? ??
          data['error'] as String? ??
          data['detail'] as String?;
    }
    return null;
  }

  String _defaultMessage(int statusCode) => 'HTTP Error $statusCode';
}
