import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/di/di.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_cubit.dart';
import 'package:audingo/modules/auth/presentation/cubits/onboarding/onboarding_state.dart';
import 'package:audingo/modules/auth/presentation/screens/onboarding/onboarding_duration_screen.dart';
import 'package:audingo/modules/auth/presentation/screens/onboarding/onboarding_goals_screen.dart';
import 'package:audingo/modules/auth/presentation/screens/onboarding/onboarding_level_screen.dart';
import 'package:audingo/modules/auth/presentation/screens/onboarding/onboarding_notifications_screen.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingFlowScreen extends StatelessWidget {
  const OnboardingFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OnboardingCubit>()..loadInitialProgress(),
      child: const _OnboardingFlowView(),
    );
  }
}

class _OnboardingFlowView extends StatelessWidget {
  const _OnboardingFlowView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        state.maybeWhen(
          completed: () {
            const LayoutRoute().go(context);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        final stepIndex = cubit.currentStepIndex;

        final isSyncing = state.maybeWhen(
          syncing: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor:
              isDark ? AppColors.darkThemeBg : AppColors.lightThemeBg,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: stepIndex > 0
                ? IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: isDark ? AppColors.white : AppColors.black,
                      size: 20,
                    ),
                    onPressed: isSyncing ? null : cubit.previousStep,
                  )
                : null,
            title: Text(
              'Step ${stepIndex + 1} of 4',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.textGrey : AppColors.darkGrey,
              ),
            ),
            centerTitle: true,
            actions: [
              TextButton(
                onPressed: isSyncing
                    ? null
                    : () {
                        cubit.finishOnboarding();
                      },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: isDark ? AppColors.textGrey : AppColors.darkGrey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(6),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: (stepIndex + 1) / 4.0,
                    backgroundColor: isDark
                        ? AppColors.darkThemeSecondary
                        : AppColors.dividerColor,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    minHeight: 5,
                  ),
                ),
              ),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Gaps.dp16,
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _buildCurrentStep(stepIndex, cubit),
                  ),
                ),
                _buildBottomBar(context, cubit, stepIndex, isSyncing),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCurrentStep(int index, OnboardingCubit cubit) {
    switch (index) {
      case 0:
        return OnboardingLevelScreen(key: const ValueKey(0), cubit: cubit);
      case 1:
        return OnboardingGoalsScreen(key: const ValueKey(1), cubit: cubit);
      case 2:
        return OnboardingDurationScreen(key: const ValueKey(2), cubit: cubit);
      case 3:
      default:
        return OnboardingNotificationsScreen(
          key: const ValueKey(3),
          cubit: cubit,
        );
    }
  }

  Widget _buildBottomBar(
    BuildContext context,
    OnboardingCubit cubit,
    int stepIndex,
    bool isSyncing,
  ) {
    final isLastStep = stepIndex == 3;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: isSyncing
              ? null
              : () {
                  if (isLastStep) {
                    cubit.finishOnboarding();
                  } else {
                    cubit.nextStep();
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.r12,
            ),
          ),
          child: isSyncing
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isLastStep ? 'Complete & Start Learning' : 'Continue',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    Gaps.dp8,
                    Icon(
                      isLastStep
                          ? Icons.rocket_launch_rounded
                          : Icons.arrow_forward_rounded,
                      size: 20,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
