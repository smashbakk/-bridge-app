import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import '../models/user_model.dart';
import '../services/firebase_auth_service.dart';
import '../utils/logger.dart';

/// App-facing auth state layer consumed by screens/widgets.
///
/// Wraps [FirebaseAuthService] rather than extending it, so Firebase-specific
/// concerns stay isolated in the service while this provider owns
/// UI-friendly conveniences (boolean success returns, local persistence of
/// the last signed-in user id).
class AuthProvider extends ChangeNotifier {
  final FirebaseAuthService _authService;

  AuthProvider(this._authService) {
    _authService.addListener(_onAuthServiceChanged);
  }

  UserModel? get user => _authService.currentUser;
  bool get isAuthenticated => _authService.isAuthenticated;
  bool get isLoading => _authService.isLoading;
  String? get errorMessage => _authService.errorMessage;

  void _onAuthServiceChanged() {
    if (_authService.isAuthenticated && _authService.currentUser != null) {
      _persistLastUserId(_authService.currentUser!.uid);
    }
    notifyListeners();
  }

  Future<void> _persistLastUserId(String uid) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.prefKeyLastUserId, uid);
    } catch (e, st) {
      AppLogger.error(
        'Failed to persist last user id',
        error: e,
        stackTrace: st,
      );
    }
  }

  void clearError() => _authService.clearError();

  Future<bool> signUpWithEmail({
    required String email,
    required String password,
  }) => _run(
    () => _authService.signUpWithEmail(email: email, password: password),
  );

  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) => _run(
    () => _authService.signInWithEmail(email: email, password: password),
  );

  Future<bool> signInWithGoogle() => _run(_authService.signInWithGoogle);

  Future<bool> signInWithApple() => _run(_authService.signInWithApple);

  Future<bool> sendPasswordResetEmail(String email) =>
      _run(() => _authService.sendPasswordResetEmail(email));

  Future<bool> signOut() => _run(_authService.signOut);

  /// Runs an [FirebaseAuthService] call, swallowing [AuthException] (already
  /// surfaced via [errorMessage]) and returning whether it succeeded.
  Future<bool> _run<T>(Future<T> Function() action) async {
    try {
      await action();
      return true;
    } on AuthException {
      return false;
    }
  }

  @override
  void dispose() {
    _authService.removeListener(_onAuthServiceChanged);
    super.dispose();
  }
}
