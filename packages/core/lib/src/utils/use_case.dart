import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../error/failures.dart';
import 'typedefs.dart';

/// Use case with parameters
abstract class UseCase<Type, Params> {
  const UseCase();

  Future<Either<Failure, Type>> call(Params params);
}

/// Use case with no parameters
abstract class UseCaseNoParams<Type> {
  const UseCaseNoParams();

  Future<Either<Failure, Type>> call();
}

/// Stream use case with parameters
abstract class StreamUseCase<Type, Params> {
  const StreamUseCase();

  ResultStream<Type> call(Params params);
}

/// No parameters marker class
class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
