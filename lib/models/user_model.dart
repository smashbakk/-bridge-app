/// Supported authentication providers.
enum AuthProviderType { google, apple, email }

/// App-level representation of a signed-in user.
///
/// This is intentionally decoupled from `firebase_auth`'s `User` type so the
/// rest of the app never depends directly on the Firebase SDK.
class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final bool emailVerified;
  final AuthProviderType provider;
  final DateTime createdAt;
  final DateTime? lastSignInAt;

  const UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.emailVerified = false,
    this.provider = AuthProviderType.email,
    required this.createdAt,
    this.lastSignInAt,
  });

  /// First name derived from [displayName], falling back to the email's
  /// local part when no display name is set.
  String get firstName {
    final name = displayName?.trim();
    if (name != null && name.isNotEmpty) {
      return name.split(' ').first;
    }
    final localPart = email.split('@').first;
    return localPart.isEmpty ? 'there' : localPart;
  }

  String get initials {
    final name = displayName?.trim();
    if (name != null && name.isNotEmpty) {
      final parts = name.split(RegExp(r'\s+'));
      final first = parts.first.isNotEmpty ? parts.first[0] : '';
      final last = parts.length > 1 && parts.last.isNotEmpty
          ? parts.last[0]
          : '';
      final initials = (first + last).toUpperCase();
      return initials.isEmpty ? '?' : initials;
    }
    return email.isNotEmpty ? email[0].toUpperCase() : '?';
  }

  bool get isValid => uid.isNotEmpty && email.isNotEmpty && email.contains('@');

  UserModel copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? photoUrl,
    bool? emailVerified,
    AuthProviderType? provider,
    DateTime? createdAt,
    DateTime? lastSignInAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      emailVerified: emailVerified ?? this.emailVerified,
      provider: provider ?? this.provider,
      createdAt: createdAt ?? this.createdAt,
      lastSignInAt: lastSignInAt ?? this.lastSignInAt,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      photoUrl: json['photoUrl'] as String?,
      emailVerified: json['emailVerified'] as bool? ?? false,
      provider: _providerFromString(json['provider'] as String?),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastSignInAt: json['lastSignInAt'] != null
          ? DateTime.parse(json['lastSignInAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'emailVerified': emailVerified,
      'provider': provider.name,
      'createdAt': createdAt.toIso8601String(),
      'lastSignInAt': lastSignInAt?.toIso8601String(),
    };
  }

  static AuthProviderType _providerFromString(String? value) {
    return AuthProviderType.values.firstWhere(
      (p) => p.name == value,
      orElse: () => AuthProviderType.email,
    );
  }

  @override
  bool operator ==(Object other) => other is UserModel && other.uid == uid;

  @override
  int get hashCode => uid.hashCode;

  @override
  String toString() => 'UserModel(uid: $uid, email: $email)';
}
