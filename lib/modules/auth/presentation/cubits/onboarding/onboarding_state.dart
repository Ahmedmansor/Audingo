import 'package:audingo/modules/auth/domain/entity/onboarding_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_state.freezed.dart';

@freezed
class OnboardingState with _$OnboardingState {
  const factory OnboardingState.initial() = _Initial;
  const factory OnboardingState.step({
    required int currentStepIndex, // 0: Level, 1: Goals, 2: Duration, 3: Notifications
    required OnboardingData data,
    @Default(false) bool isSaving,
    String? errorMessage,
  }) = _Step;
  const factory OnboardingState.syncing() = _Syncing;
  const factory OnboardingState.completed() = _Completed;
}
