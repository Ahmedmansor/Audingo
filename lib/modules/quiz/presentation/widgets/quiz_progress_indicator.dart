import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stepindicator/flutter_stepindicator.dart';

class QuizProgressIndicator extends StatelessWidget {
  final QuizCubit cubit;

  const QuizProgressIndicator({
    super.key,
    required this.cubit,
  });

  // Threshold for switching between step indicator and linear progress bar
  static const int _maxStepsForIndicator = 15;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withAlpha(51),
            AppColors.primary.withAlpha(13),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withAlpha(77),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(26),
            blurRadius: 20,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          if (state.selectedQuestions.isEmpty) {
            return const SizedBox();
          }

          final totalQuestions = state.selectedQuestions.length;
          final currentIndex = state.currentQuestionIndex;
          final progress = (currentIndex + 1) / totalQuestions;

          return Column(
            children: [
              // Progress indicator - switch between step indicator and linear progress
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: totalQuestions <= _maxStepsForIndicator
                    ? _buildStepIndicator(state)
                    : _buildLinearProgressBar(progress),
              ),
              Gaps.dp12,
              // Question counter with percentage
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Row(
                  key: ValueKey('${currentIndex}_$totalQuestions'),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      Localization.keys
                          .questionOfLength(currentIndex + 1, totalQuestions),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white.withAlpha(230),
                      ),
                    ),
                    if (totalQuestions > _maxStepsForIndicator) ...[
                      Gaps.dp8,
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withAlpha(51),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.primary.withAlpha(102),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          '${(progress * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStepIndicator(QuizState state) {
    return SizedBox(
      key: ValueKey(state.currentQuestionIndex),
      width: double.infinity,
      child: FlutterStepIndicator(
        negativeColor: AppColors.white.withAlpha(77),
        positiveColor: AppColors.primary,
        progressColor: AppColors.primary,
        height: 8,
        list: state.selectedQuestions,
        onChange: (i) {},
        page: state.currentQuestionIndex,
        division: state.selectedQuestions.length,
      ),
    );
  }

  Widget _buildLinearProgressBar(double progress) {
    return Column(
      children: [
        // Main progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return LinearProgressIndicator(
                value: value,
                minHeight: 10,
                backgroundColor: AppColors.white.withAlpha(51),
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              );
            },
          ),
        ),
        Gaps.dp8,
        // Progress dots for visual feedback
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _maxStepsForIndicator,
            (index) {
              final dotProgress = index / (_maxStepsForIndicator - 1);
              final isActive = dotProgress <= progress;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 2),
                width: isActive ? 6 : 4,
                height: isActive ? 6 : 4,
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.primary
                      : AppColors.white.withAlpha(77),
                  shape: BoxShape.circle,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
