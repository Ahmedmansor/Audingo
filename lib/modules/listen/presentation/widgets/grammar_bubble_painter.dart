import 'package:audingo/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class GrammarBubblePainter extends CustomPainter {
  final double arrowSize;
  final double borderRadius;
  final double arrowX; // Distance from right edge to arrow center
  final bool arrowPointsDown;

  GrammarBubblePainter({
    this.arrowSize = 12,
    this.borderRadius = 8,
    required this.arrowX, // Distance from right edge to arrow center
    this.arrowPointsDown = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();

    // Calculate bubble dimensions
    final bubbleHeight = size.height - arrowSize;

    // Draw rounded rectangle for the bubble
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, bubbleHeight),
      Radius.circular(borderRadius),
    );

    path.addRRect(rect);

    // Calculate arrow position from right edge
    // arrowX is the distance from right edge to arrow center
    final arrowCenterX = size.width - arrowX;
    final arrowY = arrowPointsDown ? 0 : bubbleHeight; // Top or bottom

    // Create triangular arrow
    if (arrowPointsDown) {
      // Arrow pointing down (at top of bubble)
      path.moveTo((arrowCenterX - arrowSize / 2).toDouble(), arrowY.toDouble());
      path.lineTo((arrowCenterX + arrowSize / 2).toDouble(), arrowY.toDouble());
      path.lineTo(arrowCenterX.toDouble(), (arrowY + arrowSize).toDouble());
    } else {
      // Arrow pointing down (at bottom of bubble)
      path.moveTo((arrowCenterX - arrowSize / 2).toDouble(), arrowY.toDouble());
      path.lineTo((arrowCenterX + arrowSize / 2).toDouble(), arrowY.toDouble());
      path.lineTo(arrowCenterX.toDouble(), (arrowY + arrowSize).toDouble());
    }
    path.close();

    // Fill paint for background (using mutedPurpleLavender for different style)
    final fillPaint = Paint()
      ..color = AppColors.mutedPurpleLavenderDarker
      ..style = PaintingStyle.fill;

    // Stroke paint for border (mutedPurpleLavender)
    final borderPaint = Paint()
      ..color = AppColors.mutedPurpleLavender
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Draw fill first (background)
    canvas.drawPath(path, fillPaint);

    // Draw border on top
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
