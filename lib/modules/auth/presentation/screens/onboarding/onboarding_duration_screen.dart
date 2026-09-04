import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_cubit.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class OnboardingDurationScreen extends StatelessWidget {
  final OnboardingCubit cubit;

  const OnboardingDurationScreen({
    super.key,
    required this.cubit,
  });

  static const List<Map<String, dynamic>> _durations = [
    {
      'minutes': 5,
      'title': 'Casual',
      'desc': '5 minutes / day — 1 short song',
      'icon': Icons.coffee_rounded,
    },
    {
      'minutes': 10,
      'title': 'Regular',
      'desc': '10 minutes / day — 2 songs or mini-lesson',
      'icon': Icons.bolt_rounded,
    },
    {
      'minutes': 15,
      'title': 'Committed (Recommended)',
      'desc': '15 minutes / day — Full song + quiz practice',
      'icon': Icons.local_fire_department_rounded,
    },
    {
      'minutes': 30,
      'title': 'Intense',
      'desc': '30 minutes / day — Deep listening & vocabulary master',
      'icon': Icons.fitness_center_rounded,
    },
    {
      'minutes': 60,
      'title': 'Immersion',
      'desc': '60 minutes / day — Maximum progress & podcast episodes',
      'icon': Icons.rocket_launch_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedDuration = cubit.currentData.dailyDurationMinutes;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daily Learning Goal',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Gaps.dp8,
          Text(
            'Consistency is key! Set a realistic daily goal to keep your learning streak going.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.textGrey : AppColors.darkGrey,
            ),
          ),
          Gaps.dp24,
          ..._durations.map((item) {
            final minutes = item['minutes'] as int;
            final title = item['title'] as String;
            final desc = item['desc'] as String;
            final icon = item['icon'] as IconData;
            final isSelected = selectedDuration == minutes;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => cubit.selectDailyDuration(minutes),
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
                        child: Icon(
                          icon,
                          color: isSelected
                              ? AppColors.white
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
                      Radio<int>(
                        value: minutes,
                        groupValue: selectedDuration,
                        activeColor: AppColors.primary,
                        onChanged: (val) {
                          if (val != null) {
                            cubit.selectDailyDuration(val);
                          }
                        },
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
