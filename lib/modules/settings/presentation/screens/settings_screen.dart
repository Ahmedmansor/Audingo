import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/common/widgets/loading/loading_animation.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_state.dart';
import 'package:audingo/modules/settings/presentation/widgets/settings_item.dart';
import 'package:audingo/modules/settings/presentation/widgets/voice_item_builder.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_cubit.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_state.dart';
import 'package:audingo/core/di/di.dart';
import 'package:audingo/core/feature/notification_service.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreenAppBar(
        Localization.keys.settings,
        isCenterTitle: false,
        hasElevation: true,
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: ListView(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      SettingsItem(
                        text:  Localization.keys.voices,
                        icon: Icons.mic,
                        widget: state.isVoiceChanging
                            ? LoadingIndicatorWidget(
                                backgroundColor: Theme.of(context).cardColor,
                                color: AppColors.primary,
                              )
                            : const Icon(
                                Icons.chevron_right,
                                color: AppColors.primary,
                              ),
                        onTap: state.isVoiceChanging
                            ? null
                            : () => _showVoicesBottomSheet(context,
                                state.voiceMappings, state.selectedVoiceIndex),
                      ),
                      const Divider(height: 1),
                      BlocBuilder<ThemeCubit, ThemeState>(
                        builder: (context, themeState) {
                          return SettingsItem(
                            text: Localization.keys.darkMode,
                            icon: Icons.lightbulb_outline,
                            widget: themeState.isChanging
                                ? LoadingIndicatorWidget(
                                    backgroundColor:
                                        Theme.of(context).cardColor,
                                    color: AppColors.primary,
                                  )
                                : Switch(
                                    value: themeState.isDarkMode,
                                    onChanged: (value) {
                                      context.read<ThemeCubit>().toggleTheme();
                                    },
                                    activeColor: AppColors.primary,
                                  ),
                            onTap: null,
                          );
                        },
                      ),
                      const Divider(height: 1),
                      SettingsItem(
                        text: Localization.keys.dailyStudyReminder,
                        icon: Icons.alarm_rounded,
                        widget: const Icon(
                          Icons.chevron_right,
                          color: AppColors.primary,
                        ),
                        onTap: () => _showReminderSettingsModal(context),
                      ),

                    ],
                  ),
                ),

                if (state.errorMessage != null)
                  Container(
                    margin: const EdgeInsets.only(top: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).colorScheme.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(context)
                            .colorScheme
                            .error
                            .withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: Theme.of(context).colorScheme.error,
                          size: 20,
                        ),
                        Gaps.dp8,
                        Expanded(
                          child: Text(
                            state.errorMessage!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showVoicesBottomSheet(BuildContext context, List<dynamic> voiceMappings,
      int? selectedVoiceIndex) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  Localization.keys.selectVoice,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              Gaps.dp20,
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: Theme.of(context).dividerColor,
                  ),
                  itemCount: voiceMappings.length,
                  itemBuilder: (context, index) {
                    return VoiceItemBuilder(
                      index: index,
                      voiceMapping: voiceMappings[index],
                      isSelected: selectedVoiceIndex == index,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showReminderSettingsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _ReminderSettingsBottomSheet(),
    );
  }
}


class _ReminderSettingsBottomSheet extends StatefulWidget {
  const _ReminderSettingsBottomSheet();

  @override
  State<_ReminderSettingsBottomSheet> createState() =>
      _ReminderSettingsBottomSheetState();
}

class _ReminderSettingsBottomSheetState
    extends State<_ReminderSettingsBottomSheet> {
  TimeOfDay _selectedTime = const TimeOfDay(hour: 19, minute: 40);
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCurrentSettings();
  }

  Future<void> _loadCurrentSettings() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user != null) {
        final res = await Supabase.instance.client
            .from('user_preferences')
            .select('reminder_time, reminders_enabled')
            .eq('user_id', user.id)
            .maybeSingle();

        if (res != null) {
          final timeStr = res['reminder_time']?.toString() ?? '19:40:00';
          final parts = timeStr.split(':');
          final hour = int.tryParse(parts[0]) ?? 19;
          final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 40) : 40;

          if (mounted) {

            setState(() {
              _selectedTime = TimeOfDay(hour: hour, minute: minute);
              _isLoading = false;
            });
            return;
          }
        }
      }
    } catch (_) {}
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (picked != null && mounted) {
      final formattedTime = picked.format(context);
      setState(() {
        _selectedTime = picked;
      });


      // Schedule local alarm on Android/iOS
      await getIt<NotificationService>().scheduleDailyStudyReminder(
        hour: picked.hour,
        minute: picked.minute,
      );

      // Update Supabase
      try {
        final user = Supabase.instance.client.auth.currentUser;
        if (user != null) {
          final timeStr =
              '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00';
          await Supabase.instance.client.from('user_preferences').update({
            'reminder_time': timeStr,
            'reminders_enabled': true,
            'updated_at': DateTime.now().toIso8601String(),
          }).eq('user_id', user.id);
        }
      } catch (_) {}

      Fluttertoast.showToast(
        msg: Localization.keys.alarmScheduledDaily(formattedTime),
        backgroundColor: AppColors.primary,
        textColor: Colors.white,
      );
    }
  }

  Future<void> _testInstantNotification() async {
    await getIt<NotificationService>().showInstantNotification(
      title: Localization.keys.studyReminderNotificationTitle,
      body: Localization.keys.studyReminderNotificationBody,
    );

    Fluttertoast.showToast(
      msg: Localization.keys.notificationSentCheckTray,
      backgroundColor: AppColors.primary,
      textColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: theme.dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.alarm_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                Gaps.dp12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Localization.keys.dailyStudyReminder,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        Localization.keys.dailyStudyReminderSubtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.textGrey
                              : AppColors.darkGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gaps.dp24,
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else ...[
              // Time Display & Change Button
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkThemeSecondary
                      : const Color(0xFFF7F7F8),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Localization.keys.scheduledTime,
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? AppColors.textGrey
                                : AppColors.darkGrey,
                          ),
                        ),
                        Gaps.dp4,
                        Text(
                          _selectedTime.format(context),
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.edit_calendar_rounded, size: 18),
                      label: Text(Localization.keys.changeTime),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gaps.dp20,

              // Instant Test Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: _testInstantNotification,
                  icon: const Icon(Icons.notifications_active_rounded,
                      color: AppColors.primary),
                  label: Text(
                    Localization.keys.testNotificationInstant,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
            Gaps.dp16,
          ],
        ),
      ),
    );

  }
}

