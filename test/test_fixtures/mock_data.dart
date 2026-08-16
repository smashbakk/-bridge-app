import 'package:bridge/models/user_model.dart';

/// Shared fixtures for widget/unit tests.
class MockData {
  MockData._();

  static UserModel user({
    String uid = 'test-uid',
    String email = 'jordan@example.com',
    String? displayName = 'Jordan Rivera',
    AuthProviderType provider = AuthProviderType.email,
  }) {
    return UserModel(
      uid: uid,
      email: email,
      displayName: displayName,
      emailVerified: true,
      provider: provider,
      createdAt: DateTime.utc(2026, 1, 1),
    );
  }
}
