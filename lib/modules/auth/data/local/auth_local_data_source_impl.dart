import 'package:audingo/modules/auth/data/local/auth_local_data_source.dart';
import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences _prefs;

  static const String _keyIsGuest = 'audingo_auth_is_guest';
  static const String _keyLevel = 'audingo_onboarding_level';
  static const String _keyGoals = 'audingo_onboarding_goals';
  static const String _keyDuration = 'audingo_onboarding_duration';
  static const String _keyRemindersEnabled = 'audingo_onboarding_reminders_enabled';
  static const String _keyReminderTime = 'audingo_onboarding_reminder_time';
  static const String _keyOnboardingCompleted = 'audingo_onboarding_completed';
  static const String _keyLastStep = 'audingo_onboarding_last_step';

  AuthLocalDataSourceImpl(this._prefs);

  @override
  Future<void> saveGuestMode(bool isGuest) async {
    await _prefs.setBool(_keyIsGuest, isGuest);
  }

  @override
  Future<bool> isGuestMode() async {
    return _prefs.getBool(_keyIsGuest) ?? false;
  }

  @override
  Future<void> saveLevel(String level) async {
    await _prefs.setString(_keyLevel, level);
  }

  @override
  Future<String?> getLevel() async {
    return _prefs.getString(_keyLevel);
  }

  @override
  Future<void> saveGoals(List<String> goals) async {
    await _prefs.setStringList(_keyGoals, goals);
  }

  @override
  Future<List<String>> getGoals() async {
    return _prefs.getStringList(_keyGoals) ?? const [];
  }

  @override
  Future<void> saveDailyDuration(int minutes) async {
    await _prefs.setInt(_keyDuration, minutes);
  }

  @override
  Future<int> getDailyDuration() async {
    return _prefs.getInt(_keyDuration) ?? 15;
  }

  @override
  Future<void> saveReminders({
    required bool enabled,
    required String reminderTime,
  }) async {
    await _prefs.setBool(_keyRemindersEnabled, enabled);
    await _prefs.setString(_keyReminderTime, reminderTime);
  }

  @override
  Future<bool> getRemindersEnabled() async {
    return _prefs.getBool(_keyRemindersEnabled) ?? false;
  }

  @override
  Future<String> getReminderTime() async {
    return _prefs.getString(_keyReminderTime) ?? '09:00:00';
  }

  @override
  Future<OnboardingData> getOnboardingData() async {
    final level = await getLevel();
    final goals = await getGoals();
    final duration = await getDailyDuration();
    final remindersEnabled = await getRemindersEnabled();
    final reminderTime = await getReminderTime();

    return OnboardingData(
      level: level,
      goals: goals,
      dailyDurationMinutes: duration,
      remindersEnabled: remindersEnabled,
      reminderTime: reminderTime,
    );
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return _prefs.getBool(_keyOnboardingCompleted) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    await _prefs.setBool(_keyOnboardingCompleted, completed);
  }

  @override
  Future<int> getLastCompletedStep() async {
    return _prefs.getInt(_keyLastStep) ?? 0;
  }

  @override
  Future<void> setLastCompletedStep(int step) async {
    await _prefs.setInt(_keyLastStep, step);
  }

  @override
  Future<void> clearAuthData() async {
    await _prefs.remove(_keyIsGuest);
  }
}
