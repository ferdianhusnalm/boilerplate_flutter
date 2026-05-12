import 'package:dartz/dartz.dart';

import '../error/failures.dart';

/// A result type that returns either a [Failure] or a success value [T].
typedef ResultFuture<T> = Either<Failure, T>;

/// Stream result type
typedef ResultStream<T> = Stream<Either<Failure, T>>;

/// Shorthand for dynamic maps
typedef DataMap = Map<String, dynamic>;
