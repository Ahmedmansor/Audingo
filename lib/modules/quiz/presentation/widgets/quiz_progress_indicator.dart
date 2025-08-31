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

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.05),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          BlocBuilder<QuizCubit, QuizState>(
            builder: (context, state) {
              // Simple check instead of complex state.when()
              if (state.selectedQuestions.isEmpty) {
                return const SizedBox();
              }

              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: SizedBox(
                  key: ValueKey(state.currentQuestionIndex),
                  width: double.infinity,
                  child: FlutterStepIndicator(
                    negativeColor: AppColors.white.withOpacity(0.3),
                    positiveColor: AppColors.primary,
                    progressColor: AppColors.primary,
                    height: state.selectedQuestions.length <= 11 ? 8 : 4,
                    list: state.selectedQuestions,
                    onChange: (i) {},
                    page: state.currentQuestionIndex,
                    division: state.selectedQuestions.length,
                  ),
                ),
              );
            },
          ),
          Gaps.dp12,
          BlocBuilder<QuizCubit, QuizState>(
            builder: (context, state) {
              // Simple check instead of complex state.when()
              if (state.selectedQuestions.isEmpty) {
                return const SizedBox();
              }

              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  key: ValueKey(
                      '${state.currentQuestionIndex}_${state.selectedQuestions.length}'),
                  Localization.keys.questionOfLength(
                      state.currentQuestionIndex + 1,
                      state.selectedQuestions.length),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.white.withOpacity(0.8),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
