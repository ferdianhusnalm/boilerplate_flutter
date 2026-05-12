import 'package:core/core.dart';

import '../entities/user_entity.dart';

abstract class AuthRepository {
  /// Login with email and password, returns [UserEntity] on success.
  Future<ResultFuture<UserEntity>> login({
    required String email,
    required String password,
  });

  /// Register a new user account.
  Future<ResultFuture<UserEntity>> register({
    required String name,
    required String email,
    required String password,
  });

  /// Logout and clear tokens.
  Future<ResultFuture<void>> logout();

  /// Get currently authenticated user, null if not authenticated.
  Future<ResultFuture<UserEntity?>> getCurrentUser();

  /// Check if user is authenticated.
  Future<bool> isAuthenticated();
}
