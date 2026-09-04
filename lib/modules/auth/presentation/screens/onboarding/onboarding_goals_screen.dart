import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_cubit.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class OnboardingGoalsScreen extends StatelessWidget {
  final OnboardingCubit cubit;

  const OnboardingGoalsScreen({
    super.key,
    required this.cubit,
  });

  static const List<Map<String, dynamic>> _goals = [
    {
      'title': 'Listening & Pronunciation',
      'icon': Icons.headphones_rounded,
      'desc': 'Train your ear to natural accents and rhythm',
    },
    {
      'title': 'Expand Vocabulary',
      'icon': Icons.auto_stories_rounded,
      'desc': 'Discover slang, idioms, and colloquial phrases',
    },
    {
      'title': 'Conversational Fluency',
      'icon': Icons.chat_bubble_outline_rounded,
      'desc': 'Speak confidently in everyday situations',
    },
    {
      'title': 'Grammar & Accuracy',
      'icon': Icons.spellcheck_rounded,
      'desc': 'Understand sentence structures and patterns',
    },
    {
      'title': 'Career & Business English',
      'icon': Icons.work_outline_rounded,
      'desc': 'Professional communication for work and meetings',
    },
    {
      'title': 'Exam Preparation',
      'icon': Icons.school_outlined,
      'desc': 'Prepare for IELTS, TOEFL, or academic exams',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedGoals = cubit.currentData.goals;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What are your main goals?',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Gaps.dp8,
          Text(
            'Select all that apply to customize your learning feed.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.textGrey : AppColors.darkGrey,
            ),
          ),
          Gaps.dp24,
          ..._goals.map((item) {
            final title = item['title'] as String;
            final icon = item['icon'] as IconData;
            final desc = item['desc'] as String;
            final isSelected = selectedGoals.contains(title);

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => cubit.toggleGoal(title),
                borderRadius: AppRadius.r12,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.r12,
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.12)
                        : (isDark
                            ? AppColors.darkThemeSecondary
                            : AppColors.offWhiteLightGrey.withValues(alpha: 0.5)),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : (isDark
                              ? AppColors.darkThemeBorder
                              : AppColors.dividerColor),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? AppColors.primary.withValues(alpha: 0.2)
                              : (isDark
                                  ? AppColors.darkThemeBg
                                  : AppColors.dividerColor.withValues(alpha: 0.3)),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          icon,
                          color: isSelected
                              ? AppColors.primary
                              : (isDark ? AppColors.white : AppColors.black),
                          size: 22,
                        ),
                      ),
                      Gaps.dp16,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: isSelected
                                    ? AppColors.primary
                                    : (isDark
                                        ? AppColors.white
                                        : AppColors.black),
                              ),
                            ),
                            Gaps.dp2,
                            Text(
                              desc,
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark
                                    ? AppColors.textGrey
                                    : AppColors.darkGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Checkbox(
                        value: isSelected,
                        activeColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (_) => cubit.toggleGoal(title),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
