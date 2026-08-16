import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../constants/sizes.dart';
import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../providers/auth_provider.dart';
import '../theme/colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_cards.dart';
import '../widgets/custom_dialogs.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _handleSignOut(BuildContext context) async {
    final confirmed = await AppDialogs.showConfirmation(
      context,
      title: AppStrings.signOut,
      message: AppStrings.profileSignOutConfirm,
      confirmLabel: AppStrings.signOut,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;

    final auth = context.read<AuthProvider>();
    final success = await auth.signOut();
    if (!context.mounted) return;
    if (success) {
      Navigator.of(context).pushNamedAndRemoveUntil('/auth', (route) => false);
    } else if (auth.errorMessage != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(auth.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      appBar: const CustomAppBar(
        title: AppStrings.profileTitle,
        showBackButton: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: AppSizes.avatarLg / 2,
                    backgroundColor: AppColors.teal,
                    backgroundImage: user?.photoUrl != null
                        ? NetworkImage(user!.photoUrl!)
                        : null,
                    child: user?.photoUrl == null
                        ? Text(
                            user?.initials ?? '?',
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    user?.displayName?.isNotEmpty == true
                        ? user!.displayName!
                        : (user?.firstName ?? ''),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    user?.email ?? '',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sectionGap),
            ActionCard(
              icon: Icons.notifications_none_rounded,
              title: AppStrings.profileNotifications,
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            ActionCard(
              icon: Icons.privacy_tip_outlined,
              title: AppStrings.profilePrivacy,
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            ActionCard(
              icon: Icons.tune_rounded,
              title: AppStrings.profilePreferences,
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            ActionCard(
              icon: Icons.help_outline_rounded,
              title: AppStrings.profileHelp,
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            ActionCard(
              icon: Icons.info_outline_rounded,
              title: AppStrings.profileAppInfo,
              subtitle: 'v${AppConstants.appVersion}',
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: AppSpacing.sectionGap),
            OutlinedButton.icon(
              onPressed: () => _handleSignOut(context),
              icon: const Icon(Icons.logout_rounded, color: AppColors.error),
              label: const Text(AppStrings.signOut),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(AppStrings.comingSoon)));
  }
}
