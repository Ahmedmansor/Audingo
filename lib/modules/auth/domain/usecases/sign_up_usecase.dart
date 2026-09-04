import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class SignUpUsecase {
  Result<AuthUser> call({
    required String email,
    required String password,
    String? fullName,
  });
}

@Injectable(as: SignUpUsecase)
class SignUpUsecaseImpl implements SignUpUsecase {
  final AuthRepository _repository;

  SignUpUsecaseImpl(this._repository);

  @override
  Result<AuthUser> call({
    required String email,
    required String password,
    String? fullName,
  }) {
    return _repository.signUp(
      email: email,
      password: password,
      fullName: fullName,
    );
  }
}

