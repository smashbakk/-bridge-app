import 'package:flutter/material.dart';

import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../theme/colors.dart';
import 'custom_buttons.dart';

/// Dialog helpers for BRIDGE. All dialogs are non-dismissible-by-default
/// where appropriate (loading) and themed via [DialogTheme] in [AppTheme].
class AppDialogs {
  AppDialogs._();

  static Future<void> showError(
    BuildContext context, {
    String title = 'Something went wrong',
    required String message,
  }) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.error_outline_rounded,
          color: AppColors.error,
          size: 32,
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          PrimaryButton(
            label: AppStrings.ok,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  static Future<void> showSuccess(
    BuildContext context, {
    String title = 'Success',
    required String message,
  }) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.check_circle_outline_rounded,
          color: AppColors.success,
          size: 32,
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          PrimaryButton(
            label: AppStrings.ok,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  static Future<bool> showConfirmation(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = AppStrings.ok,
    String cancelLabel = AppStrings.cancel,
    bool isDestructive = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          AppTextButton(
            label: cancelLabel,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          PrimaryButton(
            label: confirmLabel,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static void showLoading(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: AppSpacing.md),
              Text(message ?? 'Loading...'),
            ],
          ),
        ),
      ),
    );
  }

  /// Dismisses a dialog previously shown via [showLoading].
  static void hideLoading(BuildContext context) {
    final navigator = Navigator.of(context, rootNavigator: true);
    if (navigator.canPop()) navigator.pop();
  }
}
