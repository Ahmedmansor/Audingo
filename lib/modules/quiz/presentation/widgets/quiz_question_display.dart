import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/audingo_animate_icon.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audioplayers/audioplayers.dart';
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
  final AudioPlayer _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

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

  Future<void> _speakAnswer(
      String answer, String? audioUrl, SettingsCubit settingsCubit) async {
    try {
      if (audioUrl != null && audioUrl.isNotEmpty) {
        await _player.stop();
        await _player.play(UrlSource(audioUrl));
      } else {
        await settingsCubit
            .setSpeed(_isLongPress ? 0.1 : _speechRates[_tapCount]);
        await settingsCubit.speak(answer);
      }
    } catch (e) {
      debugPrint('Error playing answer audio/TTS: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsCubit = SettingsCubit.get(context);
    final activeLanguage = Localization.locale.value.languageCode;

    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        String currentQuestion = Localization.keys.questionNotAvailable;
        String currentAnswer = '';
        String? audioUrl;
        String? partOfSpeech;

        if (state.quizWords.isNotEmpty &&
            state.currentQuestionIndex < state.quizWords.length) {
          final word = state.quizWords[state.currentQuestionIndex];
          currentQuestion = state.currentPrompt ?? word.getMeaning(activeLanguage);
          currentAnswer = state.currentAnswer ?? word.word;
          audioUrl = word.audioUrl;
          partOfSpeech = word.partOfSpeech;
        } else if (state.selectedQuestions.isNotEmpty &&
            state.currentQuestionIndex < state.selectedQuestions.length) {
          currentQuestion = state.selectedQuestions[state.currentQuestionIndex];
          currentAnswer = state.currentAnswer ??
              (state.currentQuestionIndex < state.selectedAnswers.length
                  ? state.selectedAnswers[state.currentQuestionIndex]
                  : '');
        }

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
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
              // Question text + part of speech badge
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSwitcher(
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
                        key: ValueKey('${state.currentQuestionIndex}_$activeLanguage'),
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
                    if (partOfSpeech != null && partOfSpeech.isNotEmpty) ...[
                      Gaps.dp4,
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withAlpha(38),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          partOfSpeech,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Gaps.dp8,
              // Audingo logo animation - audio/TTS trigger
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
                        await _speakAnswer(
                            currentAnswer, audioUrl, settingsCubit);
                      },
                      onLongPress: () async {
                        _handleLongPress();
                        await _speakAnswer(
                            currentAnswer, audioUrl, settingsCubit);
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
