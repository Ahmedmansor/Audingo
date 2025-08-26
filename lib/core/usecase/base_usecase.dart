import 'package:flutter/foundation.dart' show immutable;
import 'package:audingo/core/typedefs/base_usecase.dart';


@immutable
abstract class _InternalUsecase {
  const _InternalUsecase();
}

@immutable
abstract class BaseUsecase<In, Out> implements _InternalUsecase {
  const BaseUsecase();

  Result<Out> call(covariant In input);
}

abstract class ResultUsecase<Out> {
  const ResultUsecase();

  Result<Out> call();
}