import 'package:flutter/material.dart';

import '../screens/auth_screen.dart';
import '../screens/email_signin_screen.dart';
import '../screens/email_signup_screen.dart';
import '../screens/reset_password_screen.dart';
import '../screens/splash_screen.dart';

/// Route names and page builders for the pre-authentication flow.
class AuthRoutes {
  AuthRoutes._();

  static const String splash = '/';
  static const String auth = '/auth';
  static const String emailSignIn = '/email-signin';
  static const String emailSignUp = '/email-signup';
  static const String resetPassword = '/reset-password';

  static const Set<String> all = {
    splash,
    auth,
    emailSignIn,
    emailSignUp,
    resetPassword,
  };

  /// Returns the route for [settings], or null if it isn't an auth route
  /// (letting [MainRoutes] or the caller handle it instead).
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final builder = switch (settings.name) {
      splash => (BuildContext _) => const SplashScreen(),
      auth => (BuildContext _) => const AuthScreen(),
      emailSignIn => (BuildContext _) => const EmailSignInScreen(),
      emailSignUp => (BuildContext _) => const EmailSignUpScreen(),
      resetPassword => (BuildContext _) => const ResetPasswordScreen(),
      _ => null,
    };
    if (builder == null) return null;
    return MaterialPageRoute(settings: settings, builder: builder);
  }
}
