import 'package:audingo/modules/auth/domain/usecases/check_otp_status_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/reset_password_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/update_password_usecase.dart';
import 'package:audingo/modules/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordUsecase _resetPasswordUsecase;
  final VerifyOtpUsecase _verifyOtpUsecase;
  final UpdatePasswordUsecase _updatePasswordUsecase;
  final CheckOtpStatusUsecase _checkOtpStatusUsecase;

  String _email = '';
  String _token = '';

  ResetPasswordCubit(
    this._resetPasswordUsecase,
    this._verifyOtpUsecase,
    this._updatePasswordUsecase,
    this._checkOtpStatusUsecase,
  ) : super(const ResetPasswordState.initial());

  String get email => _email;
  String get token => _token;

  void setEmail(String email) {
    _email = email.trim();
  }

  Future<int> checkStatus(String email) async {
    _email = email.trim();
    final statusResult = await _checkOtpStatusUsecase(email: _email);
    return statusResult.fold(
      (l) => 60,
      (r) => r.cooldownSeconds,
    );
  }


  Future<void> sendResetEmail(String email) async {
    _email = email.trim();
    emit(const ResetPasswordState.loading('Sending verification code...'));

    final result = await _resetPasswordUsecase(_email);

    await result.fold(
      (failure) async {
        emit(ResetPasswordState.error(message: failure.message));
      },
      (_) async {
        final statusResult = await _checkOtpStatusUsecase(email: _email);
        final remaining = statusResult.fold(
          (l) => 900,
          (r) => r.remainingSeconds,
        );
        emit(ResetPasswordState.otpSent(
          email: _email,
          remainingSeconds: remaining > 0 ? remaining : 900,
        ));
      },
    );
  }

  Future<void> resendOtp({String? email}) async {
    if (email != null && email.trim().isNotEmpty) {
      _email = email.trim();
    }
    if (_email.isEmpty) return;
    emit(const ResetPasswordState.loading('Checking code status...'));

    final statusResult = await _checkOtpStatusUsecase(email: _email);

    statusResult.fold(
      (failure) => emit(ResetPasswordState.error(message: failure.message)),
      (status) {
        emit(ResetPasswordState.otpSent(
          email: _email,
          remainingSeconds:
              status.remainingSeconds > 0 ? status.remainingSeconds : 900,
        ));
      },
    );
  }

  Future<void> verifyOtp(String token, {String? email}) async {
    if (email != null && email.trim().isNotEmpty) {
      _email = email.trim();
    }
    _token = token.trim();
    emit(const ResetPasswordState.loading('Verifying code...'));

    final result = await _verifyOtpUsecase(
      email: _email,
      token: _token,
    );

    result.fold(
      (failure) => emit(ResetPasswordState.error(message: failure.message)),
      (_) => emit(ResetPasswordState.otpVerified(
        email: _email,
        token: _token,
      )),
    );
  }


  Future<void> createNewPassword(String newPassword) async {
    emit(const ResetPasswordState.loading('Updating password...'));

    final result = await _updatePasswordUsecase(newPassword);

    result.fold(
      (failure) => emit(ResetPasswordState.error(message: failure.message)),
      (_) => emit(const ResetPasswordState.passwordUpdatedSuccess()),
    );
  }

  void reset() {
    _email = '';
    _token = '';
    emit(const ResetPasswordState.initial());
  }
}
