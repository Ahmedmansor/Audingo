import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class ContinueAsGuestUsecase {
  Result<AuthUser> call();
}

@Injectable(as: ContinueAsGuestUsecase)
class ContinueAsGuestUsecaseImpl implements ContinueAsGuestUsecase {
  final AuthRepository _repository;

  ContinueAsGuestUsecaseImpl(this._repository);

  @override
  Result<AuthUser> call() {
    return _repository.continueAsGuest();
  }
}
