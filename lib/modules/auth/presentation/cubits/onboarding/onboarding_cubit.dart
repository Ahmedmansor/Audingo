import 'package:audingo/core/feature/notification_service.dart';
import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';
import 'package:audingo/modules/auth/domain/usecases/onboarding_usecases.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  final SaveOnboardingDataUsecase _saveOnboardingDataUsecase;
  final UploadOnboardingPreferencesUsecase _uploadOnboardingPreferencesUsecase;
  final CheckOnboardingStatusUsecase _checkOnboardingStatusUsecase;
  final NotificationService _notificationService;

  OnboardingData _currentData = const OnboardingData();
  int _currentStepIndex = 0;

  OnboardingCubit(
    this._saveOnboardingDataUsecase,
    this._uploadOnboardingPreferencesUsecase,
    this._checkOnboardingStatusUsecase,
    this._notificationService,
  ) : super(const OnboardingState.initial());


  OnboardingData get currentData => _currentData;
  int get currentStepIndex => _currentStepIndex;

  Future<void> loadInitialProgress() async {
    final localData = await _saveOnboardingDataUsecase.getLocalData();
    final lastStep = await _checkOnboardingStatusUsecase.getLastCompletedStep();
    _currentData = localData;
    _currentStepIndex = (lastStep < 4) ? lastStep : 0;

    emit(OnboardingState.step(
      currentStepIndex: _currentStepIndex,
      data: _currentData,
    ));
  }

  void selectLevel(String level) {
    _currentData = _currentData.copyWith(level: level);
    _saveOnboardingDataUsecase.saveLevel(level);
    emit(OnboardingState.step(
      currentStepIndex: _currentStepIndex,
      data: _currentData,
    ));
  }

  void toggleGoal(String goal) {
    final goals = List<String>.from(_currentData.goals);
    if (goals.contains(goal)) {
      goals.remove(goal);
    } else {
      goals.add(goal);
    }
    _currentData = _currentData.copyWith(goals: goals);
    _saveOnboardingDataUsecase.saveGoals(goals);
    emit(OnboardingState.step(
      currentStepIndex: _currentStepIndex,
      data: _currentData,
    ));
  }

  void selectDailyDuration(int minutes) {
    _currentData = _currentData.copyWith(dailyDurationMinutes: minutes);
    _saveOnboardingDataUsecase.saveDailyDuration(minutes);
    emit(OnboardingState.step(
      currentStepIndex: _currentStepIndex,
      data: _currentData,
    ));
  }

  void toggleReminders(bool enabled) {
    _currentData = _currentData.copyWith(remindersEnabled: enabled);
    _saveOnboardingDataUsecase.saveReminders(
      enabled: enabled,
      reminderTime: _currentData.reminderTime,
    );
    emit(OnboardingState.step(
      currentStepIndex: _currentStepIndex,
      data: _currentData,
    ));
  }

  void setReminderTime(String time) {
    _currentData = _currentData.copyWith(reminderTime: time);
    _saveOnboardingDataUsecase.saveReminders(
      enabled: _currentData.remindersEnabled,
      reminderTime: time,
    );
    emit(OnboardingState.step(
      currentStepIndex: _currentStepIndex,
      data: _currentData,
    ));
  }

  void nextStep() {
    if (_currentStepIndex < 3) {
      _currentStepIndex++;
      _checkOnboardingStatusUsecase.setLastCompletedStep(_currentStepIndex);
      emit(OnboardingState.step(
        currentStepIndex: _currentStepIndex,
        data: _currentData,
      ));
    } else {
      finishOnboarding();
    }
  }

  void previousStep() {
    if (_currentStepIndex > 0) {
      _currentStepIndex--;
      emit(OnboardingState.step(
        currentStepIndex: _currentStepIndex,
        data: _currentData,
      ));
    }
  }

  Future<void> finishOnboarding() async {
    emit(const OnboardingState.syncing());
    if (_currentData.remindersEnabled) {
      final parts = _currentData.reminderTime.split(':');
      final hour = int.tryParse(parts[0]) ?? 9;
      final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;
      await _notificationService.scheduleDailyStudyReminder(
        hour: hour,
        minute: minute,
      );
      await _notificationService.showInstantNotification(
        title: 'تم ضبط منبه الدراسة اليومي! ⏰',
        body: 'سنقوم بتذكيرك يومياً في تمام الساعة ${_currentData.reminderTime} لمتابعة تعلمك مع Audingo.',
      );
    } else {
      await _notificationService.cancelStudyReminder();
    }

    await _uploadOnboardingPreferencesUsecase(_currentData);
    await _checkOnboardingStatusUsecase.setCompleted(true);
    emit(const OnboardingState.completed());
  }
}

