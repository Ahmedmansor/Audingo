import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/otp_status.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

abstract class CheckOtpStatusUsecase {
  Result<OtpStatus> call({
    required String email,
    String? userId,
  });
}

@Injectable(as: CheckOtpStatusUsecase)
class CheckOtpStatusUsecaseImpl implements CheckOtpStatusUsecase {
  final AuthRepository _repository;

  CheckOtpStatusUsecaseImpl(this._repository);

  @override
  Result<OtpStatus> call({
    required String email,
    String? userId,
  }) {
    return _repository.checkOtpStatus(email: email, userId: userId);
  }
}
