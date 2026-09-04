import 'package:equatable/equatable.dart';

enum OtpStatusType {
  readyToVerify,
  newCodeSent,
  maxAttemptsExceeded,
  expired,
  unknown,
}

class OtpStatus extends Equatable {
  final OtpStatusType status;
  final int remainingSeconds;
  final int cooldownSeconds;
  final int attempts;
  final int maxAttempts;
  final String? message;

  const OtpStatus({
    required this.status,
    this.remainingSeconds = 900,
    this.cooldownSeconds = 60,
    this.attempts = 0,
    this.maxAttempts = 5,
    this.message,
  });

  bool get isValid => status == OtpStatusType.readyToVerify;
  bool get isExpired => status == OtpStatusType.expired;

  @override
  List<Object?> get props => [
        status,
        remainingSeconds,
        cooldownSeconds,
        attempts,
        maxAttempts,
        message,
      ];
}

