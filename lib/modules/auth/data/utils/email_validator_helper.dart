import 'dart:io';
import 'package:email_validator/email_validator.dart';

class EmailValidatorHelper {
  EmailValidatorHelper._();

  static const Set<String> _disposableDomains = {
    'mailinator.com',
    'tempmail.com',
    '10minutemail.com',
    'guerrillamail.com',
    'sharklasers.com',
    'yopmail.com',
    'trashmail.com',
    'temp-mail.org',
    'dispostable.com',
    'fakeinbox.com',
    'throwawaymail.com',
    'getairmail.com',
    'mohmal.com',
    'tempail.com',
    'burnermail.io',
    'inboxkitten.com',
    'crazymailing.com',
    'fakemailgenerator.com',
  };

  static const Map<String, String> _domainTypoMap = {
    'gmial.com': 'gmail.com',
    'gmai.com': 'gmail.com',
    'gamil.com': 'gmail.com',
    'gmaill.com': 'gmail.com',
    'gmal.com': 'gmail.com',
    'yaho.com': 'yahoo.com',
    'yahooo.com': 'yahoo.com',
    'yaho.co': 'yahoo.com',
    'hotmial.com': 'hotmail.com',
    'hotmai.com': 'hotmail.com',
    'hotmali.com': 'hotmail.com',
    'outlok.com': 'outlook.com',
    'outloo.com': 'outlook.com',
    'icluod.com': 'icloud.com',
    'iclud.com': 'icloud.com',
  };

  /// Validates standard email format
  static bool isValidFormat(String email) {
    if (email.trim().isEmpty) return false;
    return EmailValidator.validate(email.trim());
  }

  /// Checks if the email domain is from a known temporary/disposable provider
  static bool isDisposable(String email) {
    final parts = email.trim().toLowerCase().split('@');
    if (parts.length != 2) return false;
    final domain = parts[1];
    return _disposableDomains.contains(domain);
  }

  /// Suggests a corrected email if a common typo is detected in the domain
  static String? getTypoSuggestion(String email) {
    final parts = email.trim().split('@');
    if (parts.length != 2) return null;
    final username = parts[0];
    final domain = parts[1].toLowerCase();

    final suggestion = _domainTypoMap[domain];
    if (suggestion != null) {
      return '$username@$suggestion';
    }
    return null;
  }

  /// Checks if MX / DNS records exist for the domain
  static Future<bool> checkDomainExists(String domain) async {
    try {
      final records = await InternetAddress.lookup(domain);
      return records.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// Validates password strength (min 8 chars, 1 uppercase, 1 lowercase, 1 digit)
  static bool isStrongPassword(String password) {
    if (password.length < 8) return false;
    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    final hasLower = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'[0-9]'));
    return hasUpper && hasLower && hasDigit;
  }

  /// Checks individual password rules for UI progress bars
  static PasswordRequirements checkPasswordRequirements(String password) {
    return PasswordRequirements(
      hasMinLength: password.length >= 8,
      hasUppercase: password.contains(RegExp(r'[A-Z]')),
      hasLowercase: password.contains(RegExp(r'[a-z]')),
      hasNumber: password.contains(RegExp(r'[0-9]')),
      hasSpecialChar: password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')),
    );
  }
}

class PasswordRequirements {
  final bool hasMinLength;
  final bool hasUppercase;
  final bool hasLowercase;
  final bool hasNumber;
  final bool hasSpecialChar;

  const PasswordRequirements({
    required this.hasMinLength,
    required this.hasUppercase,
    required this.hasLowercase,
    required this.hasNumber,
    required this.hasSpecialChar,
  });

  bool get isStrong => hasMinLength && hasUppercase && hasLowercase && hasNumber;

  double get strengthScore {
    int score = 0;
    if (hasMinLength) score++;
    if (hasUppercase) score++;
    if (hasLowercase) score++;
    if (hasNumber) score++;
    if (hasSpecialChar) score++;
    return score / 5.0;
  }
}
