import 'package:dartz/dartz.dart';

import '../error_handler/failure.dart';

export 'package:dartz/dartz.dart' show Right, Left;

typedef Result<T> = Future<Either<Failure, T>>;

typedef FetchedResult<T> = Either<Failure, T>;

typedef VoidResult = Future<Either<Failure, void>>;
