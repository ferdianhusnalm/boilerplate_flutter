import 'package:core/core.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

// ─── Register ────────────────────────────────────────────────────────────────

@lazySingleton
class RegisterUseCase extends UseCase<UserEntity, RegisterParams> {
  RegisterUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<ResultFuture<UserEntity>> call(RegisterParams params) {
    return _repository.register(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class RegisterParams extends Equatable {
  const RegisterParams({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;

  @override
  List<Object?> get props => [name, email, password];
}

// ─── Logout ───────────────────────────────────────────────────────────────────

@lazySingleton
class LogoutUseCase extends UseCaseNoParams<void> {
  LogoutUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<ResultFuture<void>> call() => _repository.logout();
}

// ─── Get Current User ─────────────────────────────────────────────────────────

@lazySingleton
class GetCurrentUserUseCase extends UseCaseNoParams<UserEntity?> {
  GetCurrentUserUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<ResultFuture<UserEntity?>> call() => _repository.getCurrentUser();
}
