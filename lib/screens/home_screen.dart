import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../providers/auth_provider.dart';
import '../theme/colors.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/custom_cards.dart';
import 'session_chat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return AppStrings.homeGreetingMorning;
    if (hour < 17) return AppStrings.homeGreetingAfternoon;
    return AppStrings.homeGreetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  0,
                ),
                child: Text(
                  '${_greeting()}, ${user?.firstName ?? 'there'}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(AppSpacing.md),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  GradientCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.homeGroundingTitle,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                color: AppColors.sand.withValues(alpha: 0.85),
                              ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          '"Progress, not perfection. Every small step you take '
                          'today is enough."',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: AppColors.white,
                                fontStyle: FontStyle.italic,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        SecondaryButton(
                          label: AppStrings.homeStartSession,
                          icon: Icons.play_arrow_rounded,
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const SessionChatScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  Text(
                    AppStrings.homeTodaysMood,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const InfoCard(
                    icon: Icons.sentiment_satisfied_alt_rounded,
                    title: 'No mood logged yet today',
                    body:
                        'Start a session to check in with how you\'re feeling.',
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  Text(
                    'Quick Actions',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ActionCard(
                    icon: Icons.self_improvement_rounded,
                    title: 'Grounding Exercise',
                    subtitle: '5-minute breathing exercise',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(AppStrings.comingSoon)),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const ActionCard(
                    icon: Icons.support_agent_rounded,
                    title: 'Support Hotlines',
                    subtitle: 'Immediate help, day or night',
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
