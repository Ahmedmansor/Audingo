import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class UpdatePasswordUsecase {
  VoidResult call(String newPassword);
}

@Injectable(as: UpdatePasswordUsecase)
class UpdatePasswordUsecaseImpl implements UpdatePasswordUsecase {
  final AuthRepository _repository;

  UpdatePasswordUsecaseImpl(this._repository);

  @override
  VoidResult call(String newPassword) {
    return _repository.updatePassword(newPassword);
  }
}
