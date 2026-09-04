import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class VerifyOtpUsecase {
  VoidResult call({
    required String email,
    required String token,
  });
}

@Injectable(as: VerifyOtpUsecase)
class VerifyOtpUsecaseImpl implements VerifyOtpUsecase {
  final AuthRepository _repository;

  VerifyOtpUsecaseImpl(this._repository);

  @override
  VoidResult call({
    required String email,
    required String token,
  }) {
    return _repository.verifyOtp(email: email, token: token);
  }
}
