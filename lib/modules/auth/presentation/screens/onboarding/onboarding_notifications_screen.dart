import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_cubit.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class OnboardingNotificationsScreen extends StatelessWidget {
  final OnboardingCubit cubit;

  const OnboardingNotificationsScreen({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final remindersEnabled = cubit.currentData.remindersEnabled;
    final reminderTime = cubit.currentData.reminderTime;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Stay on Track',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Gaps.dp8,
          Text(
            'Learners who set daily study reminders are 3.5x more likely to reach fluency.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.textGrey : AppColors.darkGrey,
            ),
          ),
          Gaps.dp32,

          // Toggle Container
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: AppRadius.r12,
              color: isDark
                  ? AppColors.darkThemeSecondary
                  : AppColors.offWhiteLightGrey.withValues(alpha: 0.5),
              border: Border.all(
                color: isDark
                    ? AppColors.darkThemeBorder
                    : AppColors.dividerColor,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.15),
                  ),
                  child: const Icon(
                    Icons.notifications_active_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                Gaps.dp16,
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daily Practice Reminder',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      Gaps.dp2,
                      Text(
                        'Get a gentle daily nudge to practice',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: remindersEnabled,
                  activeColor: AppColors.primary,
                  onChanged: (val) => cubit.toggleReminders(val),
                ),
              ],
            ),
          ),
          Gaps.dp20,

          // Time Picker if Enabled
          if (remindersEnabled) ...[
            InkWell(
              onTap: () async {
                final parts = reminderTime.split(':');
                final initialHour = int.tryParse(parts[0]) ?? 9;
                final initialMinute =
                    parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(
                    hour: initialHour,
                    minute: initialMinute,
                  ),
                );

                if (picked != null) {
                  final h = picked.hour.toString().padLeft(2, '0');
                  final m = picked.minute.toString().padLeft(2, '0');
                  cubit.setReminderTime('$h:$m:00');
                }
              },
              borderRadius: AppRadius.r12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.r12,
                  color: isDark
                      ? AppColors.darkThemeSecondary
                      : AppColors.offWhiteLightGrey.withValues(alpha: 0.5),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          color: AppColors.primary,
                          size: 22,
                        ),
                        Gaps.dp12,
                        const Text(
                          'Reminder Time',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      reminderTime.substring(0, 5),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
