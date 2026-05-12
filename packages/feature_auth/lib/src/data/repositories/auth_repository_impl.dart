import 'package:core/core.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._remoteDataSource,
    this._secureStorage,
    this._localStorage,
  );

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorage _secureStorage;
  final LocalStorage _localStorage;

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _userCacheKey = 'cached_user';

  @override
  Future<ResultFuture<UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      await _secureStorage.write(_accessTokenKey, response.accessToken);
      await _secureStorage.write(_refreshTokenKey, response.refreshToken);

      final user = UserModel.fromJson(response.user).toEntity();
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    }
  }

  @override
  Future<ResultFuture<UserEntity>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.register(
        name: name,
        email: email,
        password: password,
      );
      await _secureStorage.write(_accessTokenKey, response.accessToken);
      await _secureStorage.write(_refreshTokenKey, response.refreshToken);

      final user = UserModel.fromJson(response.user).toEntity();
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    }
  }

  @override
  Future<ResultFuture<void>> logout() async {
    try {
      await _remoteDataSource.logout();
    } catch (_) {
      // Best-effort logout — still clear local state
    } finally {
      await _secureStorage.deleteAll();
      await _localStorage.remove(_userCacheKey);
    }
    return const Right(null);
  }

  @override
  Future<ResultFuture<UserEntity?>> getCurrentUser() async {
    try {
      final isAuth = await isAuthenticated();
      if (!isAuth) return const Right(null);

      final userModel = await _remoteDataSource.getProfile();
      return Right(userModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _secureStorage.read(_accessTokenKey);
    return token != null;
  }
}
