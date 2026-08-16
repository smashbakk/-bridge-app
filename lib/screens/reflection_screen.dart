import 'package:flutter/material.dart';

import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../theme/colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_cards.dart';

class ReflectionScreen extends StatelessWidget {
  const ReflectionScreen({super.key});

  // TODO(backend): replace all placeholders below with real analytics once
  // the sessions/insights API exists.
  static const bool _hasData = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: AppStrings.reflectionTitle,
        showBackButton: false,
      ),
      body: SafeArea(
        child: _hasData ? _buildDashboard(context) : _buildEmptyState(context),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.insights_outlined,
              size: 64,
              color: AppColors.neutral300,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Not enough data yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              AppStrings.reflectionEmptyBody,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          AppStrings.reflectionMoodTrends,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        _ChartPlaceholder(label: 'Mood trend chart'),
        const SizedBox(height: AppSpacing.sectionGap),
        Text(
          AppStrings.reflectionTopEmotions,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        _ChartPlaceholder(label: 'Top emotions chart'),
        const SizedBox(height: AppSpacing.sectionGap),
        Text(
          AppStrings.reflectionSessionFrequency,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        _ChartPlaceholder(label: 'Session frequency chart'),
        const SizedBox(height: AppSpacing.sectionGap),
        Text(
          AppStrings.reflectionKeyInsights,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        const InfoCard(
          icon: Icons.lightbulb_outline_rounded,
          title: 'Key Insight',
          body: 'Insights will appear here once you have completed a few sessions.',
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        Text(
          AppStrings.reflectionRecommended,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        const ActionCard(
          icon: Icons.self_improvement_rounded,
          title: 'Try a grounding exercise',
          subtitle: 'Recommended based on your recent sessions',
        ),
      ],
    );
  }
}

class _ChartPlaceholder extends StatelessWidget {
  final String label;

  const _ChartPlaceholder({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.tealSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: AppColors.teal),
      ),
    );
  }
}
