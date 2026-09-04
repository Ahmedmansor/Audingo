import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/core/error_handler/failure.dart';

part 'auth_failure.freezed.dart';

@freezed
class AuthFailure extends Failure with _$AuthFailure {
  const factory AuthFailure.invalidCredentials([String? customMessage]) =
      _InvalidCredentials;
  const factory AuthFailure.emailAlreadyExists([String? customMessage]) =
      _EmailAlreadyExists;
  const factory AuthFailure.weakPassword([String? customMessage]) =
      _WeakPassword;
  const factory AuthFailure.invalidEmailFormat([String? customMessage]) =
      _InvalidEmailFormat;
  const factory AuthFailure.disposableEmail([String? customMessage]) =
      _DisposableEmail;
  const factory AuthFailure.emailDomainNotFound([String? customMessage]) =
      _EmailDomainNotFound;
  const factory AuthFailure.emailTypoSuggestion(
      String suggestion, [String? customMessage]) = _EmailTypoSuggestion;
  const factory AuthFailure.noInternetConnection([String? customMessage]) =
      _NoInternetConnection;
  const factory AuthFailure.otpExpired([String? customMessage]) = _OtpExpired;
  const factory AuthFailure.otpMaxAttempts([String? customMessage]) =
      _OtpMaxAttempts;
  const factory AuthFailure.invalidOtp([String? customMessage]) = _InvalidOtp;
  const factory AuthFailure.accountLocked([String? customMessage]) =
      _AccountLocked;
  const factory AuthFailure.unauthenticated([String? customMessage]) =
      _Unauthenticated;
  const factory AuthFailure.serverError([String? customMessage]) = _ServerError;
  const factory AuthFailure.unknown([String? customMessage]) = _Unknown;

  const AuthFailure._() : super('');

  @override
  String get message {
    return when(
      invalidCredentials: (msg) =>
          msg ?? 'Invalid email or password. Please try again.',
      emailAlreadyExists: (msg) =>
          msg ?? 'An account with this email already exists.',
      weakPassword: (msg) =>
          msg ?? 'Password must be at least 8 characters long.',
      invalidEmailFormat: (msg) =>
          msg ?? 'Please enter a valid email address.',
      disposableEmail: (msg) =>
          msg ?? 'Disposable email addresses are not allowed.',
      emailDomainNotFound: (msg) =>
          msg ?? 'Email domain could not be verified.',
      emailTypoSuggestion: (suggestion, msg) =>
          msg ?? 'Did you mean $suggestion?',
      noInternetConnection: (msg) =>
          msg ?? 'No internet connection. Please check your network.',
      otpExpired: (msg) =>
          msg ?? 'Verification code has expired. A new code has been sent.',
      otpMaxAttempts: (msg) =>
          msg ?? 'Maximum verification attempts exceeded. Please request a new code.',
      invalidOtp: (msg) =>
          msg ?? 'Invalid verification code. Please check and try again.',
      accountLocked: (msg) =>
          msg ?? 'Account temporarily locked due to too many failed attempts.',
      unauthenticated: (msg) =>
          msg ?? 'User is not authenticated.',
      serverError: (msg) =>
          msg ?? 'A server error occurred. Please try again later.',
      unknown: (msg) =>
          msg ?? 'An unexpected error occurred. Please try again.',
    );
  }

  @override
  String toString() => message;
}
