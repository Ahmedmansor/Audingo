import 'package:audingo/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// A simple text display for known letters (not in boxes)
/// Integrated naturally within the word
class QuizKnownLetter extends StatelessWidget {
  final String character;

  const QuizKnownLetter({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      character,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
        letterSpacing: 0.5,
        height: 1.2,
      ),
    );
  }
}
