import 'package:audingo/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class GrammarBubblePainter extends CustomPainter {
  final double arrowSize;
  final double borderRadius;

  GrammarBubblePainter({
    this.arrowSize = 12,
    this.borderRadius = 8,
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

    // Draw arrow pointing down from bottom-right (40px from right edge)
    final arrowX = size.width - 40;
    final arrowY = bubbleHeight;

    // Create triangular arrow pointing down
    path.moveTo(arrowX, arrowY);
    path.lineTo(arrowX + arrowSize, arrowY);
    path.lineTo(arrowX + arrowSize / 2, arrowY + arrowSize);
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
