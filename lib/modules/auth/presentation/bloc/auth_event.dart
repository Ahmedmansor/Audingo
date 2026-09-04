import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.checkAuthStatus() = _CheckAuthStatus;
  const factory AuthEvent.signUpRequested({
    required String email,
    required String password,
    String? fullName,
  }) = _SignUpRequested;

  const factory AuthEvent.signInRequested({
    required String email,
    required String password,
  }) = _SignInRequested;
  const factory AuthEvent.signOutRequested() = _SignOutRequested;
  const factory AuthEvent.signInWithGoogleRequested() =
      _SignInWithGoogleRequested;
  const factory AuthEvent.signInWithAppleRequested() = _SignInWithAppleRequested;
  const factory AuthEvent.continueAsGuestRequested() =
      _ContinueAsGuestRequested;
  const factory AuthEvent.authStateChanged(AuthUser? user) = _AuthStateChanged;
}
