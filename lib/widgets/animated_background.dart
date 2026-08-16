import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Visual style presets for [AnimatedBackground].
enum BackgroundStyle { bridge, waves, particles }

/// A slow, ambient animated backdrop used behind full-bleed screens like the
/// splash screen and the session chat screen.
///
/// Driven by a caller-owned [ambientController] (looping, several seconds
/// long) so multiple background layers can stay in sync with foreground
/// content animations.
class AnimatedBackground extends StatelessWidget {
  final Animation<double> ambientController;
  final BackgroundStyle style;
  final Color primaryColor;
  final Color secondaryColor;

  const AnimatedBackground({
    super.key,
    required this.ambientController,
    this.style = BackgroundStyle.bridge,
    this.primaryColor = AppColors.teal,
    this.secondaryColor = AppColors.tealDark,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryColor, secondaryColor],
            ),
          ),
        ),
        switch (style) {
          BackgroundStyle.bridge => _BridgeLayer(animation: ambientController),
          BackgroundStyle.waves => _WavesLayer(animation: ambientController),
          BackgroundStyle.particles => _ParticlesLayer(
            animation: ambientController,
            count: 24,
          ),
        },
        _FogOverlay(animation: ambientController),
      ],
    );
  }
}

class _FogOverlay extends StatelessWidget {
  final Animation<double> animation;

  const _FogOverlay({required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final radius = 0.6 + (0.15 * math.sin(animation.value * 2 * math.pi));
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: radius.clamp(0.4, 0.85),
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.12),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ParticlesLayer extends StatelessWidget {
  final Animation<double> animation;
  final int count;

  const _ParticlesLayer({required this.animation, required this.count});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: List.generate(count, (i) {
            final left = (i * 47.0 + 13) % constraints.maxWidth;
            final top = (i * 61.0 + 7) % constraints.maxHeight;
            return Positioned(
              left: left,
              top: top,
              child: AnimatedBuilder(
                animation: animation,
                builder: (context, _) {
                  final offset = (i * 0.09 + animation.value) % 1.0;
                  final opacity = (0.25 * (1 - (offset - 0.5).abs() * 2)).clamp(
                    0.0,
                    0.3,
                  );
                  final drift =
                      10 * math.sin((animation.value * 2 * math.pi) + i);
                  return Transform.translate(
                    offset: Offset(0, drift),
                    child: Opacity(
                      opacity: opacity,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.sand,
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        );
      },
    );
  }
}

class _BridgeLayer extends StatelessWidget {
  final Animation<double> animation;

  const _BridgeLayer({required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        return CustomPaint(
          painter: _BridgeLandscapePainter(progress: animation.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _WavesLayer extends StatelessWidget {
  final Animation<double> animation;

  const _WavesLayer({required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        return CustomPaint(
          painter: _WavesPainter(progress: animation.value),
          size: Size.infinite,
        );
      },
    );
  }
}

/// Paints a soft, abstract hill + suspension-bridge silhouette.
class _BridgeLandscapePainter extends CustomPainter {
  final double progress;

  const _BridgeLandscapePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final drift = 6 * math.sin(progress * 2 * math.pi);

    final hillPaint = Paint()..color = Colors.white.withValues(alpha: 0.06);
    final hillPath = Path()
      ..moveTo(0, size.height * 0.62)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.5 + drift,
        size.width * 0.5,
        size.height * 0.6,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.5 - drift,
        size.width,
        size.height * 0.62,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(hillPath, hillPaint);

    final bridgePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final left = size.width * 0.22;
    final right = size.width * 0.78;
    final deckY = size.height * 0.46;
    final apexY = deckY - 60;
    final apexX = size.width * 0.5;

    canvas.drawLine(Offset(left, deckY), Offset(apexX, apexY), bridgePaint);
    canvas.drawLine(Offset(right, deckY), Offset(apexX, apexY), bridgePaint);
    canvas.drawLine(Offset(left, deckY), Offset(right, deckY), bridgePaint);

    const cableCount = 6;
    for (var i = 0; i <= cableCount; i++) {
      final t = i / cableCount;
      final x = left + (right - left) * t;
      final towerX = t < 0.5 ? left : right;
      final towerFactor = (x - towerX).abs() / (right - left).abs();
      final y =
          deckY - (deckY - apexY) * (1 - towerFactor * 2).abs().clamp(0, 1);
      canvas.drawLine(
        Offset(x, deckY),
        Offset(x, y),
        bridgePaint..color = Colors.white.withValues(alpha: 0.12),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BridgeLandscapePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Paints several slow-moving sine-wave strokes near the bottom of the canvas.
class _WavesPainter extends CustomPainter {
  final double progress;

  const _WavesPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final wavePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < 4; i++) {
      final waveOffset = progress * 2 * math.pi + (i * 0.6);
      final path = Path()..moveTo(-20, size.height * 0.75);
      for (double x = -20; x <= size.width + 20; x += 12) {
        final y =
            size.height * 0.75 +
            18 * math.sin((x / size.width * 2 * math.pi) + waveOffset) +
            (i * 8);
        path.lineTo(x, y);
      }
      canvas.drawPath(path, wavePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavesPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
