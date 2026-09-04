import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class SignInWithAppleUsecase {
  Result<AuthUser> call();
}

@Injectable(as: SignInWithAppleUsecase)
class SignInWithAppleUsecaseImpl implements SignInWithAppleUsecase {
  final AuthRepository _repository;

  SignInWithAppleUsecaseImpl(this._repository);

  @override
  Result<AuthUser> call() {
    return _repository.signInWithApple();
  }
}
