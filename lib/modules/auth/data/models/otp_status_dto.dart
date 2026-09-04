import 'package:audingo/modules/auth/domain/entity/otp_status.dart';

class OtpStatusDto {
  final String status;
  final int remainingSeconds;
  final int cooldownSeconds;
  final int attempts;
  final int maxAttempts;
  final String? message;

  const OtpStatusDto({
    required this.status,
    this.remainingSeconds = 900,
    this.cooldownSeconds = 60,
    this.attempts = 0,
    this.maxAttempts = 5,
    this.message,
  });

  factory OtpStatusDto.fromJson(Map<String, dynamic> json) {
    return OtpStatusDto(
      status: json['status']?.toString() ?? 'ready_to_verify',
      remainingSeconds: (json['remaining_seconds'] as num?)?.toInt() ?? 900,
      cooldownSeconds: (json['cooldown_seconds'] as num?)?.toInt() ?? 60,
      attempts: (json['attempts'] as num?)?.toInt() ?? 0,
      maxAttempts: (json['max_attempts'] as num?)?.toInt() ?? 5,
      message: json['message']?.toString(),
    );
  }

  OtpStatus toEntity() {
    OtpStatusType statusType;
    switch (status) {
      case 'new_code_sent':
        statusType = OtpStatusType.newCodeSent;
        break;
      case 'ready_to_verify':
        statusType = OtpStatusType.readyToVerify;
        break;
      case 'max_attempts_exceeded':
        statusType = OtpStatusType.maxAttemptsExceeded;
        break;
      case 'expired':
        statusType = OtpStatusType.expired;
        break;
      default:
        statusType = OtpStatusType.readyToVerify;
    }

    return OtpStatus(
      status: statusType,
      remainingSeconds: remainingSeconds,
      cooldownSeconds: cooldownSeconds,
      attempts: attempts,
      maxAttempts: maxAttempts,
      message: message,
    );
  }
}

