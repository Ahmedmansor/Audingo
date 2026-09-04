import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class ResetPasswordUsecase {
  VoidResult call(String email);
}

@Injectable(as: ResetPasswordUsecase)
class ResetPasswordUsecaseImpl implements ResetPasswordUsecase {
  final AuthRepository _repository;

  ResetPasswordUsecaseImpl(this._repository);

  @override
  VoidResult call(String email) {
    return _repository.resetPasswordForEmail(email);
  }
}
