import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';
import 'package:audingo/modules/auth/domain/repository/onboarding_repository.dart';
import 'package:injectable/injectable.dart';

abstract class SaveOnboardingDataUsecase {
  Future<void> saveLevel(String level);
  Future<void> saveGoals(List<String> goals);
  Future<void> saveDailyDuration(int minutes);
  Future<void> saveReminders({
    required bool enabled,
    required String reminderTime,
  });
  Future<OnboardingData> getLocalData();
}

@Injectable(as: SaveOnboardingDataUsecase)
class SaveOnboardingDataUsecaseImpl implements SaveOnboardingDataUsecase {
  final OnboardingRepository _repository;

  SaveOnboardingDataUsecaseImpl(this._repository);

  @override
  Future<void> saveLevel(String level) => _repository.saveLevel(level);

  @override
  Future<void> saveGoals(List<String> goals) => _repository.saveGoals(goals);

  @override
  Future<void> saveDailyDuration(int minutes) =>
      _repository.saveDailyDuration(minutes);

  @override
  Future<void> saveReminders({
    required bool enabled,
    required String reminderTime,
  }) =>
      _repository.saveReminders(
        enabled: enabled,
        reminderTime: reminderTime,
      );

  @override
  Future<OnboardingData> getLocalData() =>
      _repository.getLocalOnboardingData();
}

abstract class UploadOnboardingPreferencesUsecase {
  VoidResult call(OnboardingData data);
}

@Injectable(as: UploadOnboardingPreferencesUsecase)
class UploadOnboardingPreferencesUsecaseImpl
    implements UploadOnboardingPreferencesUsecase {
  final OnboardingRepository _repository;

  UploadOnboardingPreferencesUsecaseImpl(this._repository);

  @override
  VoidResult call(OnboardingData data) => _repository.uploadPreferences(data);
}

abstract class CheckOnboardingStatusUsecase {
  Future<bool> isCompleted();
  Future<void> setCompleted(bool completed);
  Future<int> getLastCompletedStep();
  Future<void> setLastCompletedStep(int step);
}

@Injectable(as: CheckOnboardingStatusUsecase)
class CheckOnboardingStatusUsecaseImpl implements CheckOnboardingStatusUsecase {
  final OnboardingRepository _repository;

  CheckOnboardingStatusUsecaseImpl(this._repository);

  @override
  Future<bool> isCompleted() => _repository.isOnboardingCompleted();

  @override
  Future<void> setCompleted(bool completed) =>
      _repository.setOnboardingCompleted(completed);

  @override
  Future<int> getLastCompletedStep() => _repository.getLastCompletedStep();

  @override
  Future<void> setLastCompletedStep(int step) =>
      _repository.setLastCompletedStep(step);
}
