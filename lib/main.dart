import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'constants/app_constants.dart';
import 'firebase_options.dart';
import 'navigation/auth_navigator.dart';
import 'navigation/main_navigator.dart';
import 'providers/auth_provider.dart';
import 'services/firebase_auth_service.dart';
import 'theme/theme.dart';
import 'utils/logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e, st) {
    // Falls through so the UI is still browsable in local development before
    // `flutterfire configure` has been run. Auth calls will surface a clear
    // error to the user in that case rather than crashing app startup.
    AppLogger.error('Firebase failed to initialize', error: e, stackTrace: st);
  }

  runApp(const BridgeApp());
}

class BridgeApp extends StatelessWidget {
  const BridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<FirebaseAuthService>(
          create: (_) => FirebaseAuthService(),
        ),
        ChangeNotifierProxyProvider<FirebaseAuthService, AuthProvider>(
          create: (context) =>
              AuthProvider(context.read<FirebaseAuthService>()),
          update: (context, _, previous) =>
              previous ?? AuthProvider(context.read<FirebaseAuthService>()),
        ),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.light,
        initialRoute: AuthRoutes.splash,
        onGenerateRoute: (settings) =>
            AuthRoutes.generateRoute(settings) ??
            MainRoutes.generateRoute(settings),
        builder: (context, child) {
          return _ErrorBoundary(child: child ?? const SizedBox.shrink());
        },
      ),
    );
  }
}

/// Catches errors thrown while building widgets and shows a minimal fallback
/// UI instead of a blank/crashed screen. Errors are still logged via
/// [AppLogger] for diagnostics.
class _ErrorBoundary extends StatelessWidget {
  final Widget child;

  const _ErrorBoundary({required this.child});

  @override
  Widget build(BuildContext context) {
    ErrorWidget.builder = (details) {
      AppLogger.error(
        'Widget build error',
        error: details.exception,
        stackTrace: details.stack,
      );
      return Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Something went wrong. Please restart the app.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      );
    };
    return child;
  }
}
