import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_cubit.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class OnboardingLevelScreen extends StatelessWidget {
  final OnboardingCubit cubit;

  const OnboardingLevelScreen({
    super.key,
    required this.cubit,
  });

  static const List<Map<String, String>> _levels = [
    {
      'code': 'A1',
      'title': 'Beginner',
      'desc': 'I am just starting out with basic phrases',
    },
    {
      'code': 'A2',
      'title': 'Elementary',
      'desc': 'I can understand simple conversations',
    },
    {
      'code': 'B1',
      'title': 'Intermediate',
      'desc': 'I can discuss familiar topics and songs',
    },
    {
      'code': 'B2',
      'title': 'Upper Intermediate',
      'desc': 'I can understand complex ideas and podcasts',
    },
    {
      'code': 'C1',
      'title': 'Advanced',
      'desc': 'I can express ideas fluently and spontaneously',
    },
    {
      'code': 'C2',
      'title': 'Mastery',
      'desc': 'I understand virtually everything with ease',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedLevel = cubit.currentData.level;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What is your English level?',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Gaps.dp8,
          Text(
            'We will tailor audio recommendations and lyrics difficulty to match your level.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.textGrey : AppColors.darkGrey,
            ),
          ),
          Gaps.dp24,
          ..._levels.map((item) {
            final code = item['code']!;
            final title = item['title']!;
            final desc = item['desc']!;
            final isSelected = selectedLevel == code;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => cubit.selectLevel(code),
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
                              ? AppColors.primary
                              : (isDark
                                  ? AppColors.darkThemeBg
                                  : AppColors.dividerColor.withValues(alpha: 0.3)),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          code,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: isSelected
                                ? AppColors.white
                                : (isDark ? AppColors.white : AppColors.black),
                          ),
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
                                fontSize: 16,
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
                      if (isSelected)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primary,
                          size: 22,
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
