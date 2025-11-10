import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_action_buttons.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_answer_display.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_character_input_grid.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_progress_indicator.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_question_display.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audingo/common/arc_widgets/app_toast.dart';
import 'package:fluttertoast/fluttertoast.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop) return;

        final cubit = QuizCubit.get(context);
        // Only reset if quiz is not finished (user pressed back button manually)
        // If quiz is finished, let words_translation_screen handle the reset after celebration
        if (!cubit.state.isFinished) {
          cubit.resetQuiz();
          debugPrint('Quiz reset on pop (user pressed back during quiz)');
        }
        // If quiz is finished, celebration will handle reset - no action needed here
      },
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1a1a1a),
              Color(0xFF000000),
            ],
          ),
        ),
        child: const CompleteStringQuizScreen(),
      ),
    );
  }
}

class CompleteStringQuizScreen extends StatelessWidget {
  const CompleteStringQuizScreen({super.key});

  // No helper methods needed with simple state approach!

  // Helper method to move to next empty field
  void _moveToNextEmptyField(
      BuildContext context, QuizCubit cubit, int currentIndex) {
    int nextIndex = currentIndex + 1;

    // Find next empty field
    while (nextIndex < cubit.state.separatedChars.length) {
      if (cubit.state.separatedChars[nextIndex] == '' &&
          cubit.state.controllers[nextIndex].text.isEmpty) {
        FocusScope.of(context).requestFocus(cubit.state.focusNodes[nextIndex]);
        return;
      }
      nextIndex++;
    }

    // If no more empty fields, unfocus
    FocusScope.of(context).unfocus();
  }

  // Helper method to move to previous field and clear it
  void _moveToPreviousFieldAndClear(
      BuildContext context, QuizCubit cubit, int currentIndex) {
    int prevIndex = currentIndex - 1;

    // Find previous field with content
    while (prevIndex >= 0) {
      if (cubit.state.separatedChars[prevIndex] == '' &&
          cubit.state.controllers[prevIndex].text.isNotEmpty) {
        // Clear the previous field
        cubit.state.controllers[prevIndex].clear();
        // Focus on it
        FocusScope.of(context).requestFocus(cubit.state.focusNodes[prevIndex]);
        return;
      }
      prevIndex--;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = QuizCubit.get(context);

    return BlocConsumer<QuizCubit, QuizState>(
      listener: (context, state) {
        // Simple boolean checks instead of complex state.when()
        if (state.isFinished) {
          debugPrint('QuizScreen: Quiz finished! Navigating back...');
          // Navigate back without resetting quiz
          // The words_translation_screen will handle showing celebration and resetting
          Navigator.pop(context);
        }

        if (state.isCorrect) {
          AppToast.showToastMessage(
            text: '✅ Correct! Moving to next question...',
            backgroundColor: Colors.green,
            textColor: Colors.white,
            length: Toast.LENGTH_SHORT,
          );
        }

        if (state.isIncorrect) {
          AppToast.showToastMessage(
            text: '❌ Incorrect! Try again or show answer.',
            backgroundColor: Colors.red,
            textColor: Colors.white,
            length: Toast.LENGTH_SHORT,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.black,
          body: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Gaps.dp32,
                    // Progress indicator
                    QuizProgressIndicator(cubit: cubit),
                    Gaps.dp24,

                    // Question display
                    QuizQuestionDisplay(cubit: cubit),
                    Gaps.dp32,

                    // Character input grid
                    QuizCharacterInputGrid(
                      cubit: cubit,
                      onMoveToNext: (index) {
                        _moveToNextEmptyField(context, cubit, index);
                      },
                      onMoveToPreviousAndClear: (index) {
                        _moveToPreviousFieldAndClear(context, cubit, index);
                      },
                    ),
                    Gaps.dp32,

                    // Action buttons
                    QuizActionButtons(cubit: cubit),

                    // Answer display
                    BlocBuilder<QuizCubit, QuizState>(
                      builder: (context, state) {
                        // Simple boolean checks instead of complex state.when()
                        if (state.showAnswer) {
                          return QuizAnswerDisplay(
                              answer: state.currentAnswer ?? '');
                        }
                        return const SizedBox();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
