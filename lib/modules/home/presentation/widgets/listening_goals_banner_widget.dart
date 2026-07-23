import 'dart:math' as math;
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:flutter/material.dart';

class ListeningGoalsBannerWidget extends StatelessWidget {
  const ListeningGoalsBannerWidget({
    super.key,
    this.progress = 0.75,
  });

  final double progress;

  @override
  Widget build(BuildContext context) {
    final progressPercentage = (progress * 100).toInt().toString();

    return Column(
      children: [
        // ── Main orange card ─────────────────────────────────────────
        Container(
          height: 158,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                AppColors.primaryDark,
                AppColors.primaryDarker,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.45),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                // ── Circular progress ───────────────────────────────
                SizedBox(
                  width: 100,
                  height: 100,
                  child: CustomPaint(
                    painter: _CircularProgressPainter(progress: progress),
                    child: Center(
                      child: Text(
                        '$progressPercentage%',
                        style: const TextStyle(
                          fontFamily: 'DaggerSquare',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                // ── Text content ────────────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        Localization.keys.listeningGoals,
                        style: const TextStyle(
                          fontFamily: 'DaggerSquare',
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        Localization.keys.dailyProgress(progressPercentage),
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: AppColors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 14),
                      // View Goals button
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.darkGreyDarker,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          Localization.keys.viewGoals,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // ── Page indicator dots ──────────────────────────────────────
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _PageDot(isActive: true),
            SizedBox(width: 6),
            _PageDot(isActive: false),
            SizedBox(width: 6),
            _PageDot(isActive: false),
          ],
        ),
      ],
    );
  }
}

class _PageDot extends StatelessWidget {
  const _PageDot({required this.isActive});
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.white : AppColors.mediumGray,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

/// Custom painter for the circular progress ring on the banner
class _CircularProgressPainter extends CustomPainter {
  final double progress;

  const _CircularProgressPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 8;
    const strokeWidth = 9.0;

    // Track
    final trackPaint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc (starts from the top)
    final progressPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
