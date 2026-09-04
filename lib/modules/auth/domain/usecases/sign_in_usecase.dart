import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class SignInUsecase {
  Result<AuthUser> call({
    required String email,
    required String password,
  });
}

@Injectable(as: SignInUsecase)
class SignInUsecaseImpl implements SignInUsecase {
  final AuthRepository _repository;

  SignInUsecaseImpl(this._repository);

  @override
  Result<AuthUser> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email, password: password);
  }
}
