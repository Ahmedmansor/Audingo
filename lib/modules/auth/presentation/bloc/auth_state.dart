import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading([String? message]) = _Loading;
  const factory AuthState.authenticated({
    required AuthUser user,
    @Default(false) bool isNewUser,
    @Default(false) bool isOnboardingCompleted,
  }) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.guest() = _Guest;
  const factory AuthState.signUpSuccess({
    required AuthUser user,
  }) = _SignUpSuccess;
  const factory AuthState.error({
    required String message,
    String? errorCode,
  }) = _Error;
}
