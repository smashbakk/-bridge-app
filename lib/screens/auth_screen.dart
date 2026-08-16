import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../providers/auth_provider.dart';
import '../theme/colors.dart';
import '../widgets/custom_buttons.dart';

/// Entry point of the auth flow: lets the user choose Google, Apple, or
/// email sign-in. Navigates to /main automatically once authenticated.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isGoogleLoading = false;
  bool _isAppleLoading = false;

  Future<void> _handleGoogle(AuthProvider auth) async {
    setState(() => _isGoogleLoading = true);
    final success = await auth.signInWithGoogle();
    if (!mounted) return;
    setState(() => _isGoogleLoading = false);
    if (success) {
      Navigator.of(context).pushReplacementNamed('/main');
    } else if (auth.errorMessage != null) {
      _showError(auth.errorMessage!);
    }
  }

  Future<void> _handleApple(AuthProvider auth) async {
    setState(() => _isAppleLoading = true);
    final success = await auth.signInWithApple();
    if (!mounted) return;
    setState(() => _isAppleLoading = false);
    if (success) {
      Navigator.of(context).pushReplacementNamed('/main');
    } else if (auth.errorMessage != null) {
      _showError(auth.errorMessage!);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.tealGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              children: [
                const Spacer(flex: 3),
                const Icon(
                  Icons.volunteer_activism_rounded,
                  size: 72,
                  color: AppColors.sand,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  AppConstants.appName,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: AppColors.sand,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  AppConstants.appTagline,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(color: AppColors.sand.withValues(alpha: 0.85)),
                ),
                const Spacer(flex: 4),
                if (auth.errorMessage != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      auth.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.white),
                    ),
                  ),
                ],
                SecondaryButton(
                  label: AppStrings.continueWithGoogle,
                  icon: Icons.g_mobiledata_rounded,
                  isLoading: _isGoogleLoading,
                  onPressed: () => _handleGoogle(auth),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppOutlineButton(
                  label: AppStrings.continueWithApple,
                  icon: Icons.apple_rounded,
                  isLoading: _isAppleLoading,
                  foregroundColor: AppColors.sand,
                  borderColor: AppColors.sand,
                  onPressed: () => _handleApple(auth),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppOutlineButton(
                  label: AppStrings.continueWithEmail,
                  icon: Icons.mail_outline_rounded,
                  foregroundColor: AppColors.sand,
                  borderColor: AppColors.sand,
                  onPressed: () =>
                      Navigator.of(context).pushNamed('/email-signin'),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
