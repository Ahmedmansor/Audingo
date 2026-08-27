import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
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

class QuizArgs {
  final String educationItemId;
  final String? title;
  final List<String>? selectedWords;

  const QuizArgs({
    required this.educationItemId,
    this.title,
    this.selectedWords,
  });
}

class QuizScreen extends StatefulWidget {
  final QuizArgs? args;

  const QuizScreen({
    super.key,
    this.args,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.args != null && mounted) {
        context.read<QuizCubit>().loadQuizForEpisode(
              educationItemId: widget.args!.educationItemId,
              title: widget.args!.title,
              selectedWords: widget.args!.selectedWords,
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop) return;
        final cubit = QuizCubit.get(context);
        if (!cubit.state.isFinished) {
          cubit.resetQuiz();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: AppColors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            widget.args?.title ?? Localization.keys.startQuiz,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: Container(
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
          child: CompleteStringQuizScreen(args: widget.args),
        ),
      ),
    );
  }
}

class CompleteStringQuizScreen extends StatelessWidget {
  final QuizArgs? args;

  const CompleteStringQuizScreen({
    super.key,
    this.args,
  });

  void _moveToNextEmptyField(
      BuildContext context, QuizCubit cubit, int currentIndex) {
    int nextIndex = currentIndex + 1;

    while (nextIndex < cubit.state.separatedChars.length) {
      if (cubit.state.separatedChars[nextIndex] == '' &&
          cubit.state.controllers[nextIndex].text.isEmpty) {
        FocusScope.of(context).requestFocus(cubit.state.focusNodes[nextIndex]);
        return;
      }
      nextIndex++;
    }

    FocusScope.of(context).unfocus();
  }

  void _moveToPreviousFieldAndClear(
      BuildContext context, QuizCubit cubit, int currentIndex) {
    int prevIndex = currentIndex - 1;

    while (prevIndex >= 0) {
      if (cubit.state.separatedChars[prevIndex] == '' &&
          cubit.state.controllers[prevIndex].text.isNotEmpty) {
        cubit.state.controllers[prevIndex].clear();
        FocusScope.of(context).requestFocus(cubit.state.focusNodes[prevIndex]);
        return;
      }
      prevIndex--;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = QuizCubit.get(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocConsumer<QuizCubit, QuizState>(
      listener: (context, state) {
        if (state.isFinished) {
          Navigator.pop(context);
        }

        if (state.isCorrect) {
          AppToast.showToastMessage(
            text: isArabic
                ? '✅ إجابة صحيحة! الانتقال للكلمة التالية...'
                : '✅ Correct! Moving to next word...',
            backgroundColor: Colors.green,
            textColor: Colors.white,
            length: Toast.LENGTH_SHORT,
          );
        }

        if (state.isIncorrect) {
          AppToast.showToastMessage(
            text: isArabic
                ? '❌ إجابة خاطئة! حاول مرة أخرى أو اطلب التلميح.'
                : '❌ Incorrect! Try again or show hint.',
            backgroundColor: Colors.red,
            textColor: Colors.white,
            length: Toast.LENGTH_SHORT,
          );
        }
      },
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }

        if (state.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    color: Colors.redAccent,
                    size: 48,
                  ),
                  Gaps.dp16,
                  Text(
                    state.errorMessage ??
                        (isArabic
                            ? 'حدث خطأ أثناء تحميل الاختبار'
                            : 'Failed to load quiz'),
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gaps.dp16,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (state.currentEducationItemId != null) {
                        cubit.loadQuizForEpisode(
                          educationItemId: state.currentEducationItemId!,
                          title: state.currentLessonTitle,
                          selectedWords: args?.selectedWords,
                        );
                      }
                    },
                    child: Text(
                      isArabic ? 'إعادة المحاولة' : 'Retry',
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (state.quizWords.isEmpty && state.selectedQuestions.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.darkGreyDark,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.quiz_outlined,
                      color: AppColors.mediumGray,
                      size: 40,
                    ),
                  ),
                  Gaps.dp16,
                  Text(
                    isArabic
                        ? 'لا توجد كلمات مفردات للاختبار في هذه الحلقة'
                        : 'No vocabulary quiz words available for this episode',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gaps.dp8,
                  Text(
                    isArabic
                        ? 'سيتم إضافة مفردات جديدة قريباً'
                        : 'New vocabulary words will be added soon',
                    style: const TextStyle(
                      color: AppColors.mediumGray,
                      fontSize: 13,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            // Progress indicator
            QuizProgressIndicator(cubit: cubit),
            Gaps.dp24,

            // Question display (meaning/hint driven by active locale)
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
                if (state.showAnswer) {
                  return QuizAnswerDisplay(
                    answer: state.currentAnswer ?? '',
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        );
      },
    );
  }
}
