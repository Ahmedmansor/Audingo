import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';

abstract class OnboardingRepository {
  Future<void> saveLevel(String level);

  Future<void> saveGoals(List<String> goals);

  Future<void> saveDailyDuration(int minutes);

  Future<void> saveReminders({
    required bool enabled,
    required String reminderTime,
  });

  Future<OnboardingData> getLocalOnboardingData();

  VoidResult uploadPreferences(OnboardingData data);

  Future<bool> isOnboardingCompleted();

  Future<void> setOnboardingCompleted(bool completed);

  Future<int> getLastCompletedStep();

  Future<void> setLastCompletedStep(int step);
}
