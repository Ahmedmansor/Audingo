import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_state.freezed.dart';

@freezed
class ResetPasswordState with _$ResetPasswordState {
  const factory ResetPasswordState.initial() = _Initial;
  const factory ResetPasswordState.loading([String? message]) = _Loading;
  const factory ResetPasswordState.otpSent({
    required String email,
    @Default(900) int remainingSeconds,
  }) = _OtpSent;
  const factory ResetPasswordState.otpVerified({
    required String email,
    required String token,
  }) = _OtpVerified;
  const factory ResetPasswordState.passwordUpdatedSuccess() =
      _PasswordUpdatedSuccess;
  const factory ResetPasswordState.error({
    required String message,
  }) = _Error;
}
