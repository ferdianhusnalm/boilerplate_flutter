import 'package:equatable/equatable.dart';

abstract class AppException extends Equatable implements Exception {
  const AppException({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerException extends AppException {
  const ServerException({required super.message, required this.statusCode});

  final int statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

class NetworkException extends AppException {
  const NetworkException({required super.message});
}

class CacheException extends AppException {
  const CacheException({required super.message});
}

class AuthException extends AppException {
  const AuthException({required super.message});
}

class UnknownException extends AppException {
  const UnknownException({required super.message});
}
