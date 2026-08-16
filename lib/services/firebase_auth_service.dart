import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../models/user_model.dart';
import '../utils/logger.dart';

/// User-facing exception thrown by [FirebaseAuthService].
///
/// Wraps the underlying Firebase/platform error with a message that's safe
/// to show directly in the UI.
class AuthException implements Exception {
  final String message;
  final String? code;

  const AuthException(this.message, {this.code});

  @override
  String toString() => 'AuthException($code): $message';
}

/// Thin wrapper around Firebase Auth + social sign-in SDKs.
///
/// Extends [ChangeNotifier] so widgets can listen for auth state, loading,
/// and error changes directly via `Provider`/`Consumer` without a separate
/// state-management layer duplicating this state.
class FirebaseAuthService extends ChangeNotifier {
  fb.FirebaseAuth? _firebaseAuth;
  GoogleSignIn? _googleSignIn;

  /// Set when Firebase itself couldn't be reached during construction (e.g.
  /// `firebase_options.dart` still holds placeholder values). All auth
  /// actions short-circuit with this message instead of touching a null
  /// Firebase client, so a misconfigured project degrades to "auth is
  /// unavailable" rather than crashing the whole app at startup.
  String? _initError;

  StreamSubscription<fb.User?>? _authStateSubscription;

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  FirebaseAuthService({fb.FirebaseAuth? firebaseAuth, GoogleSignIn? googleSignIn}) {
    try {
      _firebaseAuth = firebaseAuth ?? fb.FirebaseAuth.instance;
      _googleSignIn = googleSignIn ?? GoogleSignIn(scopes: const ['email']);
      _authStateSubscription = _firebaseAuth!.authStateChanges().listen(
        _onAuthStateChanged,
      );
    } catch (e, st) {
      AppLogger.error('Firebase Auth unavailable', error: e, stackTrace: st);
      _initError =
          'Sign-in is unavailable: Firebase is not configured for this build. '
          'See README.md > Firebase Setup.';
    }
  }

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _onAuthStateChanged(fb.User? firebaseUser) {
    _currentUser = firebaseUser == null ? null : _toUserModel(firebaseUser);
    notifyListeners();
  }

  UserModel _toUserModel(fb.User user) {
    AuthProviderType provider = AuthProviderType.email;
    for (final info in user.providerData) {
      if (info.providerId == 'google.com') {
        provider = AuthProviderType.google;
        break;
      } else if (info.providerId == 'apple.com') {
        provider = AuthProviderType.apple;
        break;
      }
    }
    return UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoUrl: user.photoURL,
      emailVerified: user.emailVerified,
      provider: provider,
      createdAt: user.metadata.creationTime ?? DateTime.now(),
      lastSignInAt: user.metadata.lastSignInTime,
    );
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() => _setError(null);

  /// Runs [action], centralizing loading/error state management. Rethrows
  /// as [AuthException] so callers get a consistent error type.
  Future<T?> _guard<T>(Future<T> Function() action) async {
    if (_initError != null) {
      _setError(_initError);
      throw AuthException(_initError!);
    }
    _setLoading(true);
    _setError(null);
    try {
      return await action();
    } on fb.FirebaseAuthException catch (e, st) {
      final message = _mapFirebaseError(e);
      AppLogger.error('Firebase auth error', error: e, stackTrace: st);
      _setError(message);
      throw AuthException(message, code: e.code);
    } on AuthException catch (e) {
      _setError(e.message);
      rethrow;
    } catch (e, st) {
      AppLogger.error('Unexpected auth error', error: e, stackTrace: st);
      const message = 'Something went wrong. Please try again.';
      _setError(message);
      throw const AuthException(message);
    } finally {
      _setLoading(false);
    }
  }

  Future<UserModel?> signUpWithEmail({
    required String email,
    required String password,
  }) {
    return _guard<UserModel?>(() async {
      final credential = await _firebaseAuth!.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      return user == null ? null : _toUserModel(user);
    });
  }

  Future<UserModel?> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _guard<UserModel?>(() async {
      final credential = await _firebaseAuth!.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      return user == null ? null : _toUserModel(user);
    });
  }

  Future<UserModel?> signInWithGoogle() {
    return _guard<UserModel?>(() async {
      final googleUser = await _googleSignIn!.signIn();
      if (googleUser == null) {
        // User cancelled the flow — not an error, just no result.
        throw const AuthException('Sign-in was cancelled.', code: 'cancelled');
      }
      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await _firebaseAuth!.signInWithCredential(
        credential,
      );
      final user = userCredential.user;
      return user == null ? null : _toUserModel(user);
    });
  }

  Future<UserModel?> signInWithApple() {
    return _guard<UserModel?>(() async {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final oauthCredential = fb.OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );
      final userCredential = await _firebaseAuth!.signInWithCredential(
        oauthCredential,
      );
      final user = userCredential.user;
      if (user != null &&
          (user.displayName == null || user.displayName!.isEmpty) &&
          appleCredential.givenName != null) {
        final fullName =
            '${appleCredential.givenName} ${appleCredential.familyName ?? ''}'
                .trim();
        if (fullName.isNotEmpty) {
          await user.updateDisplayName(fullName);
        }
      }
      return user == null ? null : _toUserModel(user);
    });
  }

  Future<void> sendPasswordResetEmail(String email) {
    return _guard(
      () => _firebaseAuth!.sendPasswordResetEmail(email: email.trim()),
    );
  }

  Future<void> signOut() {
    return _guard<void>(() async {
      await Future.wait([_firebaseAuth!.signOut(), _googleSignIn!.signOut()]);
    });
  }

  String _mapFirebaseError(fb.FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'That email address looks invalid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
        return 'No account found with that email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account already exists with that email.';
      case 'weak-password':
        return 'Please choose a stronger password.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'network-request-failed':
        return 'Network error. Check your connection and try again.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      default:
        return e.message ?? 'Something went wrong. Please try again.';
    }
  }

  @override
  void dispose() {
    _authStateSubscription?.cancel();
    super.dispose();
  }
}
