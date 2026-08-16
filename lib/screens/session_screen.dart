import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../theme/colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/custom_cards.dart';
import 'session_chat_screen.dart';

enum _SessionFilter { week, month, all }

class _SessionSummary {
  final DateTime date;
  final Duration duration;
  final String moodSummary;

  const _SessionSummary({
    required this.date,
    required this.duration,
    required this.moodSummary,
  });
}

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  _SessionFilter _filter = _SessionFilter.week;

  // TODO(backend): replace with real session history once the sessions API
  // is wired up. Empty by default so the empty state renders on first run.
  final List<_SessionSummary> _sessions = const [];

  void _startNewSession() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const SessionChatScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.sessionsTitle,
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: AppStrings.sessionsNewSession,
            onPressed: _startNewSession,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  _FilterChip(
                    label: AppStrings.sessionsFilterWeek,
                    selected: _filter == _SessionFilter.week,
                    onSelected: () =>
                        setState(() => _filter = _SessionFilter.week),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FilterChip(
                    label: AppStrings.sessionsFilterMonth,
                    selected: _filter == _SessionFilter.month,
                    onSelected: () =>
                        setState(() => _filter = _SessionFilter.month),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FilterChip(
                    label: AppStrings.sessionsFilterAll,
                    selected: _filter == _SessionFilter.all,
                    onSelected: () =>
                        setState(() => _filter = _SessionFilter.all),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _sessions.isEmpty
                  ? _buildEmptyState(context)
                  : ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      itemCount: _sessions.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) =>
                          _buildSessionCard(context, _sessions[index]),
                    ),
            ),
          ],
        ),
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
              Icons.forum_outlined,
              size: 64,
              color: AppColors.neutral300,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.sessionsEmptyTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              AppStrings.sessionsEmptyBody,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: AppStrings.sessionsNewSession,
              onPressed: _startNewSession,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCard(BuildContext context, _SessionSummary session) {
    final dateLabel = DateFormat('MMM d, yyyy · h:mm a').format(session.date);
    final minutes = session.duration.inMinutes;
    return ActionCard(
      icon: Icons.chat_bubble_outline_rounded,
      title: dateLabel,
      subtitle: '$minutes min · ${session.moodSummary}',
      onTap: () {},
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      labelStyle: TextStyle(color: selected ? AppColors.white : AppColors.teal),
      backgroundColor: AppColors.tealSurface,
      selectedColor: AppColors.teal,
      showCheckmark: false,
    );
  }
}
