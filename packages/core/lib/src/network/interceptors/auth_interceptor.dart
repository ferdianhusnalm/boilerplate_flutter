import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../storage/secure_storage.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._secureStorage);

  final SecureStorage _secureStorage;

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _secureStorage.read(_accessTokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final refreshed = await _tryRefreshToken(err);
      if (refreshed) {
        // Retry the original request
        final opts = err.requestOptions;
        final token = await _secureStorage.read(_accessTokenKey);
        opts.headers['Authorization'] = 'Bearer $token';
        try {
          final dio = Dio();
          final response = await dio.fetch<dynamic>(opts);
          handler.resolve(response);
          return;
        } catch (_) {
          // Refresh failed — fall through to error
        }
      }
      // Token refresh failed — clear tokens and propagate
      await _clearTokens();
    }
    handler.next(err);
  }

  Future<bool> _tryRefreshToken(DioException err) async {
    final refreshToken = await _secureStorage.read(_refreshTokenKey);
    if (refreshToken == null) return false;

    try {
      final dio = Dio();
      final response = await dio.post<Map<String, dynamic>>(
        '${err.requestOptions.baseUrl}/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      final data = response.data;
      if (data != null) {
        await _secureStorage.write(
            _accessTokenKey, data['access_token'] as String);
        await _secureStorage.write(
            _refreshTokenKey, data['refresh_token'] as String);
        return true;
      }
    } catch (_) {
      return false;
    }
    return false;
  }

  Future<void> _clearTokens() async {
    await _secureStorage.delete(_accessTokenKey);
    await _secureStorage.delete(_refreshTokenKey);
  }
}
