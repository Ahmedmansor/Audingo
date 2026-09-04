import 'dart:io';
import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/data/failure/auth_failure.dart';
import 'package:audingo/modules/auth/data/models/auth_user_dto.dart';
import 'package:audingo/modules/auth/data/models/otp_status_dto.dart';
import 'package:audingo/modules/auth/data/remote/auth_remote_data_source.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final supa.SupabaseClient _supabase;

  AuthRemoteDataSourceImpl(this._supabase);

  @override
  Result<AuthUserDto> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email.trim(),
        password: password,
        data: {
          if (fullName != null && fullName.trim().isNotEmpty) ...{
            'full_name': fullName.trim(),
            'name': fullName.trim(),
            'first_name': fullName.trim().split(' ').first,
          },
          'is_email_verified': false,
        },
      );



      final user = response.user;
      if (user == null) {
        return const Left(AuthFailure.serverError('Failed to create account'));
      }

      // Trigger Brevo send-otp Edge Function
      try {
        await _supabase.functions.invoke(
          'send-otp',
          body: {
            'email': email.trim(),
            'user_id': user.id,
            'type': 'signup',
          },
        );
        Fimber.i('Brevo OTP sent for new user signup: ${user.email}');
      } catch (fnError) {
        Fimber.w('Could not trigger Brevo send-otp during signup: $fnError');
      }

      Fimber.i('User successfully signed up: ${user.id}');
      return Right(AuthUserDto.fromSupabaseUser(user));
    } on supa.AuthException catch (e, stack) {
      Fimber.e('AuthException during signUp: ${e.message}',
          ex: e, stacktrace: stack);
      if (e.message.toLowerCase().contains('already registered') ||
          e.message.toLowerCase().contains('already exists')) {
        return const Left(AuthFailure.emailAlreadyExists());
      }
      return Left(AuthFailure.invalidCredentials(e.message));
    } on SocketException catch (e) {
      Fimber.e('Network error during signUp: $e');
      return const Left(AuthFailure.noInternetConnection());
    } catch (e, stack) {
      Fimber.e('Unexpected error during signUp: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }


  @override
  Result<AuthUserDto> signInWithPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );

      final user = response.user;
      if (user == null) {
        return const Left(AuthFailure.invalidCredentials());
      }

      Fimber.i('User signed in: ${user.id}');
      return Right(AuthUserDto.fromSupabaseUser(user));
    } on supa.AuthException catch (e, stack) {
      Fimber.e('AuthException during signIn: ${e.message}',
          ex: e, stacktrace: stack);
      return Left(AuthFailure.invalidCredentials(e.message));
    } on SocketException catch (e) {
      Fimber.e('Network error during signIn: $e');
      return const Left(AuthFailure.noInternetConnection());
    } catch (e, stack) {
      Fimber.e('Unexpected error during signIn: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }

  @override
  VoidResult signOut() async {
    try {
      await _supabase.auth.signOut();
      Fimber.i('User signed out');
      return const Right(null);
    } catch (e, stack) {
      Fimber.e('Error during signOut: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }

  @override
  Result<AuthUserDto> signInWithOAuthGoogle() async {
    try {
      final success = await _supabase.auth.signInWithOAuth(
        supa.OAuthProvider.google,
        redirectTo: 'io.supabase.flutter://callback',
      );

      if (!success) {
        return const Left(AuthFailure.serverError('Google sign in cancelled'));
      }

      final user = _supabase.auth.currentUser;
      if (user != null) {
        return Right(AuthUserDto.fromSupabaseUser(user));
      }

      return const Left(AuthFailure.unknown('Could not complete Google sign-in'));
    } on supa.AuthException catch (e) {
      return Left(AuthFailure.serverError(e.message));
    } catch (e) {
      return Left(AuthFailure.unknown(e.toString()));
    }
  }

  @override
  Result<AuthUserDto> signInWithOAuthApple() async {
    try {
      final success = await _supabase.auth.signInWithOAuth(
        supa.OAuthProvider.apple,
        redirectTo: 'io.supabase.flutter://callback',
      );

      if (!success) {
        return const Left(AuthFailure.serverError('Apple sign in cancelled'));
      }

      final user = _supabase.auth.currentUser;
      if (user != null) {
        return Right(AuthUserDto.fromSupabaseUser(user));
      }

      return const Left(AuthFailure.unknown('Could not complete Apple sign-in'));
    } on supa.AuthException catch (e) {
      return Left(AuthFailure.serverError(e.message));
    } catch (e) {
      return Left(AuthFailure.unknown(e.toString()));
    }
  }

  @override
  Result<AuthUserDto?> getCurrentUser() async {
    try {
      if (_supabase.auth.currentUser == null) {
        return const Right(null);
      }

      supa.User? user;
      try {
        final res = await _supabase.auth.getUser();
        user = res.user;
      } on supa.AuthException catch (authErr) {
        Fimber.w('Auth session invalid or user deleted on server: ${authErr.message}');
        try {
          await _supabase.auth.signOut();
        } catch (_) {}
        return const Right(null);
      } on SocketException catch (netErr) {
        Fimber.d('Device offline, using cached user: $netErr');
        user = _supabase.auth.currentUser;
      } catch (err) {
        final errStr = err.toString().toLowerCase();
        if (errStr.contains('user not found') ||
            errStr.contains('invalid') ||
            errStr.contains('jwt') ||
            errStr.contains('401') ||
            errStr.contains('403')) {
          Fimber.w('User session revoked/deleted: $err');
          try {
            await _supabase.auth.signOut();
          } catch (_) {}
          return const Right(null);
        }
        user = _supabase.auth.currentUser;
      }

      if (user == null) {
        return const Right(null);
      }
      return Right(AuthUserDto.fromSupabaseUser(user));
    } catch (e) {
      return Left(AuthFailure.unknown(e.toString()));
    }
  }



  @override
  Stream<AuthUserDto?> get authStateChanges {
    return _supabase.auth.onAuthStateChange.map((event) {
      final user = event.session?.user ?? _supabase.auth.currentUser;
      if (user == null) return null;
      return AuthUserDto.fromSupabaseUser(user);
    });
  }

  @override
  VoidResult resetPasswordForEmail(String email) async {
    try {
      final response = await _supabase.functions.invoke(
        'send-otp',
        body: {
          'email': email.trim(),
          'type': 'recovery',
        },
      );

      if (response.status >= 400) {
        final errorMsg = (response.data is Map)
            ? response.data['error']?.toString() ?? 'Failed to send reset code'
            : 'Failed to send reset code';
        return Left(AuthFailure.serverError(errorMsg));
      }

      Fimber.i('Password reset OTP sent via Brevo for: $email');
      return const Right(null);
    } on SocketException catch (e) {
      Fimber.e('Network error during resetPassword: $e');
      return const Left(AuthFailure.noInternetConnection());
    } catch (e, stack) {
      Fimber.e('Unexpected error in resetPassword: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }

  @override
  VoidResult verifyOtp({
    required String email,
    required String token,
  }) async {
    try {
      final response = await _supabase.functions.invoke(
        'verify-otp',
        body: {
          'email': email.trim(),
          'code': token.trim(),
          'type': 'verification',
        },
      );

      if (response.status >= 400 ||
          (response.data is Map && response.data['valid'] == false)) {
        final errorMsg = (response.data is Map)
            ? response.data['error']?.toString() ?? 'Invalid verification code'
            : 'Invalid verification code';

        if (errorMsg.toLowerCase().contains('expired')) {
          return const Left(AuthFailure.otpExpired());
        }
        return Left(AuthFailure.invalidOtp(errorMsg));
      }

      // Refresh session and user from server so isEmailVerified updates immediately
      try {
        await _supabase.auth.refreshSession();
        await _supabase.auth.getUser();
      } catch (e) {
        Fimber.w('Error refreshing session after verifyOtp: $e');
      }

      Fimber.i('OTP successfully verified via Brevo Edge Function for: $email');
      return const Right(null);
    } on SocketException catch (e) {
      Fimber.e('Network error during verifyOtp: $e');
      return const Left(AuthFailure.noInternetConnection());
    } catch (e, stack) {
      Fimber.e('Unexpected error during verifyOtp: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }



  @override
  VoidResult updatePassword(String newPassword) async {
    try {
      await _supabase.auth.updateUser(
        supa.UserAttributes(password: newPassword),
      );
      Fimber.i('Password updated successfully');
      return const Right(null);
    } on supa.AuthException catch (e, stack) {
      Fimber.e('AuthException during updatePassword: ${e.message}',
          ex: e, stacktrace: stack);
      return Left(AuthFailure.serverError(e.message));
    } on SocketException catch (e) {
      Fimber.e('Network error during updatePassword: $e');
      return const Left(AuthFailure.noInternetConnection());
    } catch (e, stack) {
      Fimber.e('Unexpected error during updatePassword: $e',
          ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }

  @override
  Result<OtpStatusDto> checkOtpStatus({
    required String email,
    String? userId,
  }) async {
    try {
      // 1. Try invoking the Edge Function if available
      try {
        final response = await _supabase.functions.invoke(
          'check-otp-status',
          body: {
            'email': email.trim(),
            'user_id': userId,
          },
        );

        if (response.data is Map<String, dynamic>) {
          return Right(OtpStatusDto.fromJson(response.data as Map<String, dynamic>));
        }
      } catch (functionError) {
        Fimber.w('Edge Function not reachable, falling back to database query: $functionError');
      }

      // 2. Database query fallback
      final query = _supabase
          .from('otp_codes')
          .select()
          .eq('email', email.trim())
          .order('created_at', ascending: false)
          .limit(1);

      final List<dynamic> records = await query;
      if (records.isEmpty) {
        return const Right(OtpStatusDto(
          status: 'ready_to_verify',
          remainingSeconds: 900,
        ));
      }

      final record = records.first as Map<String, dynamic>;
      final expiresAt = DateTime.tryParse(record['expires_at']?.toString() ?? '');
      final attempts = (record['attempts'] as num?)?.toInt() ?? 0;
      final maxAttempts = (record['max_attempts'] as num?)?.toInt() ?? 5;

      if (attempts >= maxAttempts) {
        return const Right(OtpStatusDto(
          status: 'max_attempts_exceeded',
          remainingSeconds: 0,
        ));
      }

      if (expiresAt != null && expiresAt.isBefore(DateTime.now())) {
        return const Right(OtpStatusDto(
          status: 'expired',
          remainingSeconds: 0,
        ));
      }

      final remaining = expiresAt != null
          ? expiresAt.difference(DateTime.now()).inSeconds
          : 900;

      return Right(OtpStatusDto(
        status: 'ready_to_verify',
        remainingSeconds: remaining > 0 ? remaining : 0,
        attempts: attempts,
        maxAttempts: maxAttempts,
      ));
    } catch (e, stack) {
      Fimber.e('Error checking OTP status: $e', ex: e, stacktrace: stack);
      return const Right(OtpStatusDto(
        status: 'ready_to_verify',
        remainingSeconds: 900,
      ));
    }
  }

  @override
  VoidResult uploadPreferences({
    required String userId,
    required Map<String, dynamic> preferences,
  }) async {
    try {
      final payload = {
        'user_id': userId,
        ...preferences,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await _supabase.from('user_preferences').upsert(
            payload,
            onConflict: 'user_id',
          );

      Fimber.i('User preferences uploaded for $userId');
      return const Right(null);
    } on SocketException catch (e) {
      Fimber.e('Network error during uploadPreferences: $e');
      return const Left(AuthFailure.noInternetConnection());
    } catch (e, stack) {
      Fimber.e('Error uploading preferences: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.serverError(e.toString()));
    }
  }

  @override
  Result<Map<String, dynamic>?> getUserPreferences(String userId) async {
    try {
      final response = await _supabase
          .from('user_preferences')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      return Right(response);
    } catch (e, stack) {
      Fimber.e('Error fetching user preferences: $e', ex: e, stacktrace: stack);
      return Left(AuthFailure.unknown(e.toString()));
    }
  }
}
