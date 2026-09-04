import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class GetCurrentUserUsecase {
  Result<AuthUser?> call();
}

@Injectable(as: GetCurrentUserUsecase)
class GetCurrentUserUsecaseImpl implements GetCurrentUserUsecase {
  final AuthRepository _repository;

  GetCurrentUserUsecaseImpl(this._repository);

  @override
  Result<AuthUser?> call() {
    return _repository.getCurrentUser();
  }
}
