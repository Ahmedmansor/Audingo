import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/data/models/auth_user_dto.dart';
import 'package:audingo/modules/auth/data/models/otp_status_dto.dart';

abstract class AuthRemoteDataSource {
  Result<AuthUserDto> signUp({
    required String email,
    required String password,
    String? fullName,
  });


  Result<AuthUserDto> signInWithPassword({
    required String email,
    required String password,
  });

  VoidResult signOut();

  Result<AuthUserDto> signInWithOAuthGoogle();

  Result<AuthUserDto> signInWithOAuthApple();

  Result<AuthUserDto?> getCurrentUser();

  Stream<AuthUserDto?> get authStateChanges;

  VoidResult resetPasswordForEmail(String email);

  VoidResult verifyOtp({
    required String email,
    required String token,
  });

  VoidResult updatePassword(String newPassword);

  Result<OtpStatusDto> checkOtpStatus({
    required String email,
    String? userId,
  });

  VoidResult uploadPreferences({
    required String userId,
    required Map<String, dynamic> preferences,
  });

  Result<Map<String, dynamic>?> getUserPreferences(String userId);
}
