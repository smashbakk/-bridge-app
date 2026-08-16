import 'package:bridge/services/firebase_auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseAuth extends Mock implements fb.FirebaseAuth {}

class MockGoogleSignIn extends Mock implements GoogleSignIn {}

class MockUserCredential extends Mock implements fb.UserCredential {}

class MockUser extends Mock implements fb.User {}

class MockUserMetadata extends Mock implements fb.UserMetadata {}

void main() {
  late MockFirebaseAuth mockAuth;
  late MockGoogleSignIn mockGoogleSignIn;
  late FirebaseAuthService service;

  setUp(() {
    mockAuth = MockFirebaseAuth();
    mockGoogleSignIn = MockGoogleSignIn();
    when(() => mockAuth.authStateChanges())
        .thenAnswer((_) => const Stream.empty());
    service = FirebaseAuthService(
      firebaseAuth: mockAuth,
      googleSignIn: mockGoogleSignIn,
    );
  });

  MockUser buildMockUser({
    String uid = 'uid-123',
    String email = 'jordan@example.com',
    String? displayName,
  }) {
    final user = MockUser();
    final metadata = MockUserMetadata();
    when(() => metadata.creationTime).thenReturn(DateTime.utc(2026, 1, 1));
    when(() => metadata.lastSignInTime).thenReturn(DateTime.utc(2026, 1, 1));
    when(() => user.uid).thenReturn(uid);
    when(() => user.email).thenReturn(email);
    when(() => user.displayName).thenReturn(displayName);
    when(() => user.photoURL).thenReturn(null);
    when(() => user.emailVerified).thenReturn(false);
    when(() => user.providerData).thenReturn(const []);
    when(() => user.metadata).thenReturn(metadata);
    return user;
  }

  group('signUpWithEmail', () {
    test(
      'returns a UserModel built from the resulting Firebase user',
      () async {
        final mockUser = buildMockUser(displayName: 'Jordan Rivera');
        final credential = MockUserCredential();
        when(() => credential.user).thenReturn(mockUser);
        when(
          () => mockAuth.createUserWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => credential);

        final result = await service.signUpWithEmail(
          email: 'jordan@example.com',
          password: 'password123',
        );

        expect(result?.uid, 'uid-123');
        expect(result?.email, 'jordan@example.com');
        expect(result?.displayName, 'Jordan Rivera');
        expect(service.isLoading, isFalse);
        expect(service.errorMessage, isNull);
      },
    );
  });

  group('signInWithEmail error mapping', () {
    test(
      'maps wrong-password to a friendly message and sets errorMessage',
      () async {
        when(
          () => mockAuth.signInWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(fb.FirebaseAuthException(code: 'wrong-password'));

        expect(
          () => service.signInWithEmail(
            email: 'jordan@example.com',
            password: 'wrong',
          ),
          throwsA(
            isA<AuthException>().having(
              (e) => e.message,
              'message',
              'Incorrect email or password.',
            ),
          ),
        );
        await Future<void>.delayed(Duration.zero);
        expect(service.errorMessage, 'Incorrect email or password.');
        expect(service.isLoading, isFalse);
      },
    );

    test('maps user-not-found to a friendly message', () async {
      when(
        () => mockAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(fb.FirebaseAuthException(code: 'user-not-found'));

      await expectLater(
        service.signInWithEmail(
          email: 'nobody@example.com',
          password: 'password123',
        ),
        throwsA(
          isA<AuthException>().having(
            (e) => e.message,
            'message',
            'No account found with that email.',
          ),
        ),
      );
    });
  });

  group('signOut', () {
    test('signs out of both Firebase and Google', () async {
      when(() => mockAuth.signOut()).thenAnswer((_) async {});
      when(() => mockGoogleSignIn.signOut()).thenAnswer((_) async => null);

      await service.signOut();

      verify(() => mockAuth.signOut()).called(1);
      verify(() => mockGoogleSignIn.signOut()).called(1);
    });
  });
}
