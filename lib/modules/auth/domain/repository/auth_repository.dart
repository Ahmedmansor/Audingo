import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/entity/otp_status.dart';

abstract class AuthRepository {
  Result<AuthUser> signUp({
    required String email,
    required String password,
    String? fullName,
  });


  Result<AuthUser> signIn({
    required String email,
    required String password,
  });

  VoidResult signOut();

  Result<AuthUser> signInWithGoogle();

  Result<AuthUser> signInWithApple();

  Result<AuthUser> continueAsGuest();

  Result<AuthUser?> getCurrentUser();

  Stream<AuthUser?> get authStateChanges;

  VoidResult resetPasswordForEmail(String email);

  VoidResult verifyOtp({
    required String email,
    required String token,
  });

  VoidResult updatePassword(String newPassword);

  Result<OtpStatus> checkOtpStatus({
    required String email,
    String? userId,
  });

  Result<bool> isEmailVerified();
}
