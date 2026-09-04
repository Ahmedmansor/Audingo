import 'dart:math';
import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/auth/data/local/auth_local_data_source.dart';
import 'package:audingo/modules/auth/data/remote/auth_remote_data_source.dart';
import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';
import 'package:audingo/modules/auth/domain/repository/onboarding_repository.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';


@Injectable(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  final AuthLocalDataSource _localDataSource;
  final AuthRemoteDataSource _remoteDataSource;

  OnboardingRepositoryImpl(
    this._localDataSource,
    this._remoteDataSource,
  );

  @override
  Future<void> saveLevel(String level) async {
    await _localDataSource.saveLevel(level);
    await _localDataSource.setLastCompletedStep(1);
  }

  @override
  Future<void> saveGoals(List<String> goals) async {
    await _localDataSource.saveGoals(goals);
    await _localDataSource.setLastCompletedStep(2);
  }

  @override
  Future<void> saveDailyDuration(int minutes) async {
    await _localDataSource.saveDailyDuration(minutes);
    await _localDataSource.setLastCompletedStep(3);
  }

  @override
  Future<void> saveReminders({
    required bool enabled,
    required String reminderTime,
  }) async {
    await _localDataSource.saveReminders(
      enabled: enabled,
      reminderTime: reminderTime,
    );
    await _localDataSource.setLastCompletedStep(4);
  }

  @override
  Future<OnboardingData> getLocalOnboardingData() {
    return _localDataSource.getOnboardingData();
  }

  @override
  VoidResult uploadPreferences(OnboardingData data) async {
    // 1. Mark onboarding completed locally first
    await _localDataSource.setOnboardingCompleted(true);

    // 2. Check if user is logged in
    final userResult = await _remoteDataSource.getCurrentUser();
    final userDto = userResult.fold((l) => null, (r) => r);

    if (userDto == null) {
      // Guest mode or offline: preferences saved locally
      Fimber.i('User is guest or offline; preferences saved locally');
      return const Right(null);
    }

    // 3. Upload with Exponential Backoff (max 3 retries)
    return _uploadWithBackoff(userDto.id, data.toJson());
  }

  VoidResult _uploadWithBackoff(
    String userId,
    Map<String, dynamic> preferences, {
    int attempt = 0,
  }) async {

    const maxAttempts = 3;
    final result = await _remoteDataSource.uploadPreferences(
      userId: userId,
      preferences: preferences,
    );

    return result.fold(
      (failure) async {
        if (attempt >= maxAttempts - 1) {
          Fimber.w('Failed to upload preferences after $maxAttempts attempts: ${failure.message}');
          // Still return Right because local preferences are saved, don't block user
          return const Right(null);
        }

        final delaySeconds = pow(2, attempt + 1).toInt();
        Fimber.d('Retrying uploadPreferences in $delaySeconds seconds (attempt ${attempt + 1})');
        await Future.delayed(Duration(seconds: delaySeconds));
        return _uploadWithBackoff(userId, preferences, attempt: attempt + 1);
      },
      (success) => const Right(null),
    );
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    final userResult = await _remoteDataSource.getCurrentUser();
    final userDto = userResult.fold((l) => null, (r) => r);

    final isGuest = await _localDataSource.isGuestMode();
    if (userDto != null && !isGuest) {

      try {
        final prefsResult =
            await _remoteDataSource.getUserPreferences(userDto.id);
        final prefs = prefsResult.fold((l) => null, (r) => r);
        if (prefs == null) {
          await _localDataSource.setOnboardingCompleted(false);
          return false;
        } else {
          await _localDataSource.setOnboardingCompleted(true);
          return true;
        }
      } catch (e) {
        Fimber.w('Error checking remote user preferences: $e');
      }
    }

    return _localDataSource.isOnboardingCompleted();
  }


  @override
  Future<void> setOnboardingCompleted(bool completed) {
    return _localDataSource.setOnboardingCompleted(completed);
  }

  @override
  Future<int> getLastCompletedStep() {
    return _localDataSource.getLastCompletedStep();
  }

  @override
  Future<void> setLastCompletedStep(int step) {
    return _localDataSource.setLastCompletedStep(step);
  }
}
