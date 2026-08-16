import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/sizes.dart';
import '../theme/colors.dart';

/// Compact ambient-audio player shown at the top of the session chat screen.
///
/// This is a presentational placeholder: [isPlaying] and [onPlayPause] are
/// controlled by the parent so a real playback engine can be wired in later
/// without changing this widget's API.
class AudioPlayerWidget extends StatefulWidget {
  final String title;
  final String subtitle;
  final bool isPlaying;
  final VoidCallback? onPlayPause;

  const AudioPlayerWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.isPlaying = true,
    this.onPlayPause,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _visualizerController;

  @override
  void initState() {
    super.initState();
    _visualizerController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _visualizerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        border: Border.all(color: AppColors.sand.withValues(alpha: 0.2)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onPlayPause,
            child: Container(
              width: AppSizes.avatarSm + 16,
              height: AppSizes.avatarSm + 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.terracotta,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.terracotta.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                widget.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                color: AppColors.white,
                size: AppSizes.iconMd,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.sand,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  widget.subtitle,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.sand.withValues(alpha: 0.7)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (widget.isPlaying)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                3,
                (i) =>
                    _VisualizerBar(index: i, animation: _visualizerController),
              ),
            ),
        ],
      ),
    );
  }
}

class _VisualizerBar extends StatelessWidget {
  final int index;
  final Animation<double> animation;

  const _VisualizerBar({required this.index, required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final wave = math.sin((animation.value * 2 * math.pi) + (index * 0.8));
        final height = 8 + (6 * (0.5 + 0.5 * wave));
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Container(
            width: 3,
            height: height,
            decoration: BoxDecoration(
              color: AppColors.sand.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      },
    );
  }
}
