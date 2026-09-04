import 'package:equatable/equatable.dart';

class OnboardingData extends Equatable {
  final String? level;
  final List<String> goals;
  final int dailyDurationMinutes;
  final bool remindersEnabled;
  final String reminderTime;
  final String timezone;

  const OnboardingData({
    this.level,
    this.goals = const [],
    this.dailyDurationMinutes = 15,
    this.remindersEnabled = false,
    this.reminderTime = '09:00:00',
    this.timezone = 'UTC',
  });

  OnboardingData copyWith({
    String? level,
    List<String>? goals,
    int? dailyDurationMinutes,
    bool? remindersEnabled,
    String? reminderTime,
    String? timezone,
  }) {
    return OnboardingData(
      level: level ?? this.level,
      goals: goals ?? this.goals,
      dailyDurationMinutes: dailyDurationMinutes ?? this.dailyDurationMinutes,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      reminderTime: reminderTime ?? this.reminderTime,
      timezone: timezone ?? this.timezone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'goals': goals,
      'daily_duration_minutes': dailyDurationMinutes,
      'reminders_enabled': remindersEnabled,
      'reminder_time': reminderTime,
      'timezone': timezone,
    };
  }

  factory OnboardingData.fromJson(Map<String, dynamic> json) {
    return OnboardingData(
      level: json['level'] as String?,
      goals: (json['goals'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      dailyDurationMinutes: json['daily_duration_minutes'] as int? ?? 15,
      remindersEnabled: json['reminders_enabled'] as bool? ?? false,
      reminderTime: json['reminder_time'] as String? ?? '09:00:00',
      timezone: json['timezone'] as String? ?? 'UTC',
    );
  }

  @override
  List<Object?> get props => [
        level,
        goals,
        dailyDurationMinutes,
        remindersEnabled,
        reminderTime,
        timezone,
      ];
}
