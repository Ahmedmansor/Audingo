import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/audingo_animate_icon.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuizQuestionDisplay extends StatefulWidget {
  final QuizCubit cubit;

  const QuizQuestionDisplay({
    super.key,
    required this.cubit,
  });

  @override
  State<QuizQuestionDisplay> createState() => _QuizQuestionDisplayState();
}

class _QuizQuestionDisplayState extends State<QuizQuestionDisplay> {
  static const List<double> _speechRates = [0.4, 0.5, 0.6, 0.7];
  int _tapCount = 0;
  bool _isLongPress = false;

  void _handleTap() {
    setState(() {
      _tapCount = (_tapCount + 1) % _speechRates.length;
      _isLongPress = false;
    });
  }

  void _handleLongPress() {
    setState(() {
      _isLongPress = true;
    });
  }

  Future<void> _speakAnswer(String answer, SettingsCubit settingsCubit) async {
    try {
      await settingsCubit
          .setSpeed(_isLongPress ? 0.1 : _speechRates[_tapCount]);
      await settingsCubit.speak(answer);
    } catch (e) {
      debugPrint('Error speaking answer: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsCubit = SettingsCubit.get(context);

    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final currentQuestion =
            state.currentQuestionIndex < state.selectedQuestions.length
                ? state.selectedQuestions[state.currentQuestionIndex]
                : Localization.keys.questionNotAvailable;

        // Get current answer - prefer currentAnswer if available, otherwise get from selectedAnswers
        final currentAnswer = state.currentAnswer ??
            (state.currentQuestionIndex < state.selectedAnswers.length
                ? state.selectedAnswers[state.currentQuestionIndex]
                : '');

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary.withAlpha(51),
                AppColors.primary.withAlpha(26),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.primary.withAlpha(77),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(51),
                blurRadius: 12,
                spreadRadius: 1,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Question text
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.05, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOut,
                        )),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    key: ValueKey(state.currentQuestionIndex),
                    currentQuestion,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium!.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
              Gaps.dp8,
              // Audingo logo animation - compact design
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withAlpha(64),
                      Colors.black.withAlpha(51),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withAlpha(77),
                    width: 1,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: AudingoLogoAnimation(
                      word: currentAnswer,
                      speechRate: _speechRates[_tapCount],
                      isLongPress: _isLongPress,
                      onTap: () async {
                        _handleTap();
                        await _speakAnswer(currentAnswer, settingsCubit);
                      },
                      onLongPress: () async {
                        _handleLongPress();
                        await _speakAnswer(currentAnswer, settingsCubit);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
