import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class QuizAnswerDisplay extends StatelessWidget {
  final String answer;

  const QuizAnswerDisplay({
    super.key,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.verticalDividerColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryLight.withAlpha(30),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              key: const ValueKey('answer_label'),
              Localization.keys.answer,
              style: context.textTheme.bodySmall!.copyWith(
                color: AppColors.white,
                letterSpacing: 1.2,
              ),
            ),
          ),
          Gaps.dp8,
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: Text(
              key: ValueKey(answer),
              answer,
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge!.copyWith(
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
