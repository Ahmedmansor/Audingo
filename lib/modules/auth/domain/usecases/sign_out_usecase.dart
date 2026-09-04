import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class SignOutUsecase {
  VoidResult call();
}

@Injectable(as: SignOutUsecase)
class SignOutUsecaseImpl implements SignOutUsecase {
  final AuthRepository _repository;

  SignOutUsecaseImpl(this._repository);

  @override
  VoidResult call() {
    return _repository.signOut();
  }
}
