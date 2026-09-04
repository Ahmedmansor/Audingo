import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';

abstract class AuthLocalDataSource {
  Future<void> saveGuestMode(bool isGuest);
  Future<bool> isGuestMode();

  Future<void> saveLevel(String level);
  Future<String?> getLevel();

  Future<void> saveGoals(List<String> goals);
  Future<List<String>> getGoals();

  Future<void> saveDailyDuration(int minutes);
  Future<int> getDailyDuration();

  Future<void> saveReminders({
    required bool enabled,
    required String reminderTime,
  });
  Future<bool> getRemindersEnabled();
  Future<String> getReminderTime();

  Future<OnboardingData> getOnboardingData();

  Future<bool> isOnboardingCompleted();
  Future<void> setOnboardingCompleted(bool completed);

  Future<int> getLastCompletedStep();
  Future<void> setLastCompletedStep(int step);

  Future<void> clearAuthData();
}
