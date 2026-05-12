import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../models/login_request_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(
      {required String email, required String password});
  Future<AuthResponseModel> register(
      {required String name, required String email, required String password});
  Future<void> logout();
  Future<UserModel> getProfile();
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final result = await _apiClient.post<AuthResponseModel>(
      '/auth/login',
      data: LoginRequestModel(email: email, password: password).toJson(),
      fromJson: (json) =>
          AuthResponseModel.fromJson(json as Map<String, dynamic>),
    );
    return result.fold(
      (failure) =>
          throw ServerException(message: failure.message, statusCode: 401),
      (response) => response,
    );
  }

  @override
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final result = await _apiClient.post<AuthResponseModel>(
      '/auth/register',
      data: {'name': name, 'email': email, 'password': password},
      fromJson: (json) =>
          AuthResponseModel.fromJson(json as Map<String, dynamic>),
    );
    return result.fold(
      (failure) =>
          throw ServerException(message: failure.message, statusCode: 400),
      (response) => response,
    );
  }

  @override
  Future<void> logout() async {
    await _apiClient.post<void>('/auth/logout');
  }

  @override
  Future<UserModel> getProfile() async {
    final result = await _apiClient.get<UserModel>(
      '/auth/me',
      fromJson: (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
    return result.fold(
      (failure) =>
          throw ServerException(message: failure.message, statusCode: 401),
      (user) => user,
    );
  }
}
