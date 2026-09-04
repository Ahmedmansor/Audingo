import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class SignInWithGoogleUsecase {
  Result<AuthUser> call();
}

@Injectable(as: SignInWithGoogleUsecase)
class SignInWithGoogleUsecaseImpl implements SignInWithGoogleUsecase {
  final AuthRepository _repository;

  SignInWithGoogleUsecaseImpl(this._repository);

  @override
  Result<AuthUser> call() {
    return _repository.signInWithGoogle();
  }
}
