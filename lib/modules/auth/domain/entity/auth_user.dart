import 'package:equatable/equatable.dart';

enum AuthRole {
  authenticated,
  guest,
}

class AuthUser extends Equatable {
  final String id;
  final String email;
  final bool isEmailVerified;
  final DateTime? createdAt;
  final AuthRole role;
  final String? fullName;
  final String? avatarUrl;

  const AuthUser({
    required this.id,
    required this.email,
    this.isEmailVerified = false,
    this.createdAt,
    this.role = AuthRole.authenticated,
    this.fullName,
    this.avatarUrl,
  });

  bool get isGuest => role == AuthRole.guest;

  static const AuthUser guest = AuthUser(
    id: 'guest_user_id',
    email: 'guest@audingo.app',
    isEmailVerified: true,
    role: AuthRole.guest,
    fullName: 'Guest User',
  );

  AuthUser copyWith({
    String? id,
    String? email,
    bool? isEmailVerified,
    DateTime? createdAt,
    AuthRole? role,
    String? fullName,
    String? avatarUrl,
  }) {
    return AuthUser(
      id: id ?? this.id,
      email: email ?? this.email,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      createdAt: createdAt ?? this.createdAt,
      role: role ?? this.role,
      fullName: fullName ?? this.fullName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        isEmailVerified,
        createdAt,
        role,
        fullName,
        avatarUrl,
      ];
}
