import 'package:audingo/modules/auth/domain/entity/auth_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

class AuthUserDto {
  final String id;
  final String email;
  final bool isEmailVerified;
  final DateTime? createdAt;
  final String? fullName;
  final String? avatarUrl;

  const AuthUserDto({
    required this.id,
    required this.email,
    this.isEmailVerified = false,
    this.createdAt,
    this.fullName,
    this.avatarUrl,
  });

  factory AuthUserDto.fromSupabaseUser(supa.User user) {
    final metadata = user.userMetadata ?? {};
    final isOAuth = user.appMetadata['provider'] != 'email' &&
        user.appMetadata['provider'] != null;
    final isVerified = isOAuth ||
        metadata['is_email_verified'] == true ||
        (metadata['is_email_verified'] != false && user.emailConfirmedAt != null);


    return AuthUserDto(
      id: user.id,
      email: user.email ?? '',
      isEmailVerified: isVerified,
      createdAt: DateTime.tryParse(user.createdAt),
      fullName: metadata['full_name'] as String? ??
          metadata['name'] as String?,
      avatarUrl: metadata['avatar_url'] as String?,
    );
  }

  AuthUser toEntity({AuthRole role = AuthRole.authenticated}) {
    return AuthUser(
      id: id,
      email: email,
      isEmailVerified: isEmailVerified,
      createdAt: createdAt,
      role: role,
      fullName: fullName,
      avatarUrl: avatarUrl,
    );
  }
}
