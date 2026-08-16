import 'package:flutter/material.dart';

import '../constants/sizes.dart';
import '../constants/spacing.dart';
import '../theme/colors.dart';

/// General-purpose card with an icon, title, and body — used for tips,
/// grounding statements, and static informational content.
class InfoCard extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String? body;
  final Color? backgroundColor;
  final Widget? trailing;

  const InfoCard({
    super.key,
    this.icon,
    required this.title,
    this.body,
    this.backgroundColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (icon != null) ...[
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.tealSurface,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                ),
                child: Icon(icon, color: AppColors.teal, size: AppSizes.iconMd),
              ),
              const SizedBox(width: AppSpacing.md),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  if (body != null) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(body!, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

/// Status pill/badge for showing a state such as "Completed" or "In Progress".
enum StatusKind { success, warning, error, info, neutral }

class StatusCard extends StatelessWidget {
  final String label;
  final StatusKind kind;
  final IconData? icon;

  const StatusCard({
    super.key,
    required this.label,
    this.kind = StatusKind.info,
    this.icon,
  });

  Color get _color => switch (kind) {
    StatusKind.success => AppColors.success,
    StatusKind.warning => AppColors.warning,
    StatusKind.error => AppColors.error,
    StatusKind.info => AppColors.info,
    StatusKind.neutral => AppColors.neutral500,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: _color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: _color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Full-bleed gradient card, used for hero/welcome sections.
class GradientCard extends StatelessWidget {
  final Widget child;
  final Gradient gradient;
  final EdgeInsetsGeometry padding;

  const GradientCard({
    super.key,
    required this.child,
    this.gradient = AppColors.tealGradient,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: child,
    );
  }
}

/// Tappable card with a leading icon and trailing chevron — used for
/// navigation-style list entries (e.g. settings rows, library categories).
class ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? iconBackgroundColor;

  const ActionCard({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.iconColor,
    this.iconBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: iconBackgroundColor ?? AppColors.tealSurface,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? AppColors.teal,
                  size: AppSizes.iconMd,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleSmall),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.neutral400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
