import 'package:bridge/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final createdAt = DateTime.utc(2026, 1, 1);

  group('UserModel', () {
    test('firstName falls back to email local part when no display name', () {
      final user = UserModel(
        uid: 'abc',
        email: 'jordan@example.com',
        createdAt: createdAt,
      );
      expect(user.firstName, 'jordan');
    });

    test('firstName uses first word of display name when present', () {
      final user = UserModel(
        uid: 'abc',
        email: 'jordan@example.com',
        displayName: 'Jordan Rivera',
        createdAt: createdAt,
      );
      expect(user.firstName, 'Jordan');
    });

    test('initials combine first and last name initials', () {
      final user = UserModel(
        uid: 'abc',
        email: 'jordan@example.com',
        displayName: 'Jordan Rivera',
        createdAt: createdAt,
      );
      expect(user.initials, 'JR');
    });

    test('initials fall back to first email letter with no display name', () {
      final user = UserModel(
        uid: 'abc',
        email: 'jordan@example.com',
        createdAt: createdAt,
      );
      expect(user.initials, 'J');
    });

    test('isValid requires a non-empty uid and a well-formed email', () {
      final valid = UserModel(
        uid: 'abc',
        email: 'jordan@example.com',
        createdAt: createdAt,
      );
      final missingUid = UserModel(
        uid: '',
        email: 'jordan@example.com',
        createdAt: createdAt,
      );
      final badEmail = UserModel(
        uid: 'abc',
        email: 'not-an-email',
        createdAt: createdAt,
      );

      expect(valid.isValid, isTrue);
      expect(missingUid.isValid, isFalse);
      expect(badEmail.isValid, isFalse);
    });

    test('toJson/fromJson round-trips all fields', () {
      final user = UserModel(
        uid: 'abc',
        email: 'jordan@example.com',
        displayName: 'Jordan Rivera',
        photoUrl: 'https://example.com/photo.png',
        emailVerified: true,
        provider: AuthProviderType.google,
        createdAt: createdAt,
        lastSignInAt: createdAt.add(const Duration(days: 1)),
      );

      final restored = UserModel.fromJson(user.toJson());

      expect(restored.uid, user.uid);
      expect(restored.email, user.email);
      expect(restored.displayName, user.displayName);
      expect(restored.photoUrl, user.photoUrl);
      expect(restored.emailVerified, user.emailVerified);
      expect(restored.provider, user.provider);
      expect(restored.createdAt, user.createdAt);
      expect(restored.lastSignInAt, user.lastSignInAt);
    });

    test('fromJson defaults provider to email when missing/unknown', () {
      final json = {
        'uid': 'abc',
        'email': 'jordan@example.com',
        'createdAt': createdAt.toIso8601String(),
      };
      expect(UserModel.fromJson(json).provider, AuthProviderType.email);
    });

    test('equality is based on uid only', () {
      final a = UserModel(
        uid: 'abc',
        email: 'a@example.com',
        createdAt: createdAt,
      );
      final b = UserModel(
        uid: 'abc',
        email: 'b@example.com',
        createdAt: createdAt,
      );
      final c = UserModel(
        uid: 'xyz',
        email: 'a@example.com',
        createdAt: createdAt,
      );

      expect(a, equals(b));
      expect(a, isNot(equals(c)));
    });
  });
}
