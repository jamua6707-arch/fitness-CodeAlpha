import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Circular progress ring that animates from 0 to [progress] on first build
/// and smoothly between values afterwards.
class ProgressRing extends StatelessWidget {
  /// Creates a ring. [progress] is clamped to `0..1`.
  const ProgressRing({
    super.key,
    required this.progress,
    required this.color,
    this.size = AppSizes.ringSize,
    this.strokeWidth = AppSizes.ringStroke,
    this.trackColor,
    this.child,
  });

  final double progress;
  final Color color;
  final double size;
  final double strokeWidth;

  /// Background track colour; defaults to a tint of [color].
  final Color? trackColor;

  /// Content drawn in the centre (usually a percentage).
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: progress.clamp(0, 1).toDouble()),
      duration: AppDurations.slow,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => CustomPaint(
        size: Size.square(size),
        painter: _RingPainter(
          progress: value,
          color: color,
          trackColor: trackColor ?? AppColors.tint(color, 0.18),
          strokeWidth: strokeWidth,
        ),
        child: child,
      ),
      child: SizedBox.square(
        dimension: size,
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final track = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawArc(rect, 0, 2 * math.pi, false, track);

    if (progress <= 0) return;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress ||
      old.color != color ||
      old.trackColor != trackColor ||
      old.strokeWidth != strokeWidth;
}
