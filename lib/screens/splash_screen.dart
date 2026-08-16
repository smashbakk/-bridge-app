import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_constants.dart';
import '../services/firebase_auth_service.dart';
import '../theme/colors.dart';
import '../widgets/animated_background.dart';

/// First screen shown on app launch.
///
/// Plays a short branded animation while [FirebaseAuthService] resolves the
/// current auth state (its stream may not have emitted yet on cold start),
/// then routes to the main app or the auth flow.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _textController;
  late final AnimationController _ambientController;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _textController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _ambientController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _textController.forward();
    });

    _navigateWhenReady();
  }

  Future<void> _navigateWhenReady() async {
    await Future.delayed(AppConstants.splashDuration);
    if (!mounted) return;
    final authService = context.read<FirebaseAuthService>();
    final route = authService.isAuthenticated ? '/main' : '/auth';
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBackground(
            ambientController: _ambientController,
            style: BackgroundStyle.particles,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _logoController,
                      curve: Curves.easeOutBack,
                    ),
                  ),
                  child: FadeTransition(
                    opacity: _logoController,
                    child: _AnimatedLogo(controller: _logoController),
                  ),
                ),
                const SizedBox(height: 40),
                FadeTransition(
                  opacity: _textController,
                  child: SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(0, 0.3),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _textController,
                            curve: Curves.easeOut,
                          ),
                        ),
                    child: Column(
                      children: [
                        Text(
                          AppConstants.appName,
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(
                                color: AppColors.sand,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 3,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Understand better. Connect deeper.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppColors.sand.withValues(alpha: 0.85),
                                letterSpacing: 0.5,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedLogo extends StatelessWidget {
  final AnimationController controller;

  const _AnimatedLogo({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final pulse = 1.0 + (0.04 * controller.value);
        return Transform.scale(
          scale: pulse,
          child: SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.sand.withValues(alpha: 0.1),
                    border: Border.all(
                      color: AppColors.sand.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                ),
                const Icon(
                  Icons.volunteer_activism_rounded,
                  size: 76,
                  color: AppColors.sand,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
