import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/data/failure/auth_failure.dart';
import 'package:audingo/modules/auth/data/local/auth_local_data_source.dart';
import 'package:audingo/modules/auth/data/remote/auth_remote_data_source.dart';
import 'package:audingo/modules/auth/data/utils/email_validator_helper.dart';
import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:audingo/modules/auth/domain/entity/otp_status.dart';
import 'package:audingo/modules/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
  );

  @override
  Result<AuthUser> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    // 1. Validation
    if (!EmailValidatorHelper.isValidFormat(email)) {
      return const Left(AuthFailure.invalidEmailFormat());
    }

    if (EmailValidatorHelper.isDisposable(email)) {
      return const Left(AuthFailure.disposableEmail());
    }

    final suggestion = EmailValidatorHelper.getTypoSuggestion(email);
    if (suggestion != null && suggestion != email) {
      return Left(AuthFailure.emailTypoSuggestion(suggestion));
    }

    if (password.length < 8) {
      return const Left(AuthFailure.weakPassword());
    }

    // 2. Remote Call
    final result = await _remoteDataSource.signUp(
      email: email,
      password: password,
      fullName: fullName,
    );


    return result.fold(
      (failure) => Left(failure),
      (dto) async {
        await _localDataSource.saveGuestMode(false);
        return Right(dto.toEntity());
      },
    );
  }

  @override
  Result<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    if (!EmailValidatorHelper.isValidFormat(email)) {
      return const Left(AuthFailure.invalidEmailFormat());
    }

    final result = await _remoteDataSource.signInWithPassword(
      email: email,
      password: password,
    );

    return result.fold(
      (failure) => Left(failure),
      (dto) async {
        await _localDataSource.saveGuestMode(false);
        return Right(dto.toEntity());
      },
    );
  }

  @override
  VoidResult signOut() async {
    await _localDataSource.saveGuestMode(false);
    await _localDataSource.clearAuthData();
    return _remoteDataSource.signOut();
  }

  @override
  Result<AuthUser> signInWithGoogle() async {
    final result = await _remoteDataSource.signInWithOAuthGoogle();
    return result.fold(
      (failure) => Left(failure),
      (dto) async {
        await _localDataSource.saveGuestMode(false);
        return Right(dto.toEntity());
      },
    );
  }

  @override
  Result<AuthUser> signInWithApple() async {
    final result = await _remoteDataSource.signInWithOAuthApple();
    return result.fold(
      (failure) => Left(failure),
      (dto) async {
        await _localDataSource.saveGuestMode(false);
        return Right(dto.toEntity());
      },
    );
  }

  @override
  Result<AuthUser> continueAsGuest() async {
    await _localDataSource.saveGuestMode(true);
    return const Right(AuthUser.guest);
  }

  @override
  Result<AuthUser?> getCurrentUser() async {
    final isGuest = await _localDataSource.isGuestMode();
    if (isGuest) {
      return const Right(AuthUser.guest);
    }

    final result = await _remoteDataSource.getCurrentUser();
    return result.fold(
      (failure) => Left(failure),
      (dto) => Right(dto?.toEntity()),
    );
  }

  @override
  Stream<AuthUser?> get authStateChanges {
    return _remoteDataSource.authStateChanges.asyncMap((dto) async {
      if (dto != null) {
        return dto.toEntity();
      }
      final isGuest = await _localDataSource.isGuestMode();
      if (isGuest) {
        return AuthUser.guest;
      }
      return null;
    });
  }

  @override
  VoidResult resetPasswordForEmail(String email) async {
    if (!EmailValidatorHelper.isValidFormat(email)) {
      return const Left(AuthFailure.invalidEmailFormat());
    }

    return _remoteDataSource.resetPasswordForEmail(email);
  }

  @override
  VoidResult verifyOtp({
    required String email,
    required String token,
  }) async {
    if (token.trim().length != 6) {
      return const Left(AuthFailure.invalidOtp('Code must be 6 digits'));
    }

    return _remoteDataSource.verifyOtp(
      email: email,
      token: token,
    );
  }

  @override
  VoidResult updatePassword(String newPassword) async {
    if (newPassword.length < 8) {
      return const Left(AuthFailure.weakPassword());
    }

    return _remoteDataSource.updatePassword(newPassword);
  }

  @override
  Result<OtpStatus> checkOtpStatus({
    required String email,
    String? userId,
  }) async {
    final result = await _remoteDataSource.checkOtpStatus(
      email: email,
      userId: userId,
    );

    return result.fold(
      (failure) => Left(failure),
      (dto) => Right(dto.toEntity()),
    );
  }

  @override
  Result<bool> isEmailVerified() async {
    final isGuest = await _localDataSource.isGuestMode();
    if (isGuest) return const Right(true);

    final userResult = await _remoteDataSource.getCurrentUser();
    return userResult.fold(
      (failure) => Left(failure),
      (dto) => Right(dto?.isEmailVerified ?? false),
    );
  }
}
