import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:injectable/injectable.dart';
import 'package:remove_diacritic/remove_diacritic.dart';
import 'package:vibration/vibration.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fimber/fimber.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/domain/entities/quiz_word.dart';
import 'package:audingo/modules/quiz/domain/usecases/get_episode_quiz_words_usecase.dart';

part 'quiz_cubit.freezed.dart';
part 'quiz_state.dart';

@injectable
class QuizCubit extends Cubit<QuizState> {
  static const int _maxEmptyFields = 3;
  static const int _minEmptyFields = 1;
  static const int _vibrationDuration = 500;

  final GetEpisodeQuizWordsUseCase _getEpisodeQuizWordsUseCase;
  final AudioPlayer _audioPlayer = AudioPlayer();

  QuizCubit(this._getEpisodeQuizWordsUseCase) : super(const QuizState());

  static QuizCubit get(BuildContext context) => BlocProvider.of<QuizCubit>(context);

  /// Load quiz words for an episode directly from the lightweight RPC query
  Future<void> loadQuizForEpisode({
    required String educationItemId,
    String? title,
    String? languageCode,
    List<String>? selectedWords,
  }) async {
    emit(state.copyWith(
      isLoading: true,
      hasError: false,
      errorMessage: null,
      currentEducationItemId: educationItemId,
      currentLessonTitle: title,
      quizWords: [],
      currentQuestionIndex: 0,
      separatedChars: [],
      controllers: [],
      emptyIndexes: [],
      focusNodes: [],
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
      currentAnswer: null,
      currentPrompt: null,
    ));

    final result = await _getEpisodeQuizWordsUseCase(educationItemId);

    result.fold(
      (failure) {
        Fimber.e('Failed to load quiz words: ${failure.message}');
        emit(state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: failure.message,
        ));
      },
      (words) {
        List<QuizWord> filteredWords = words;
        if (selectedWords != null && selectedWords.isNotEmpty) {
          final selectedSet =
              selectedWords.map((s) => s.toLowerCase().trim()).toSet();
          filteredWords = words.where((w) {
            final wordLower = w.word.toLowerCase().trim();
            final arabicMeaning = w.getMeaning('ar').toLowerCase().trim();
            return selectedSet.contains(wordLower) ||
                selectedSet.contains(arabicMeaning) ||
                selectedSet.any((sel) =>
                    sel.isNotEmpty &&
                    (wordLower == sel || arabicMeaning == sel));
          }).toList();
        }

        Fimber.d(
            'Loaded ${filteredWords.length} quiz words (out of ${words.length} total) for episode $educationItemId');
        emit(state.copyWith(
          isLoading: false,
          hasError: false,
          quizWords: filteredWords,
          currentQuestionIndex: 0,
        ));

        if (filteredWords.isNotEmpty) {
          prepareQuestion(languageCode: languageCode);
        }
      },
    );
  }

  /// Prepare the current question (masking characters and setting the prompt)
  void prepareString() => prepareQuestion();

  void prepareQuestion({String? languageCode}) {
    if (state.quizWords.isEmpty ||
        state.currentQuestionIndex >= state.quizWords.length) {
      Fimber.w('Cannot prepare question: quiz words empty or index out of bounds');
      return;
    }

    final currentWordObj = state.quizWords[state.currentQuestionIndex];
    final originalString = currentWordObj.word;
    final activeLanguage =
        languageCode ?? Localization.locale.value.languageCode;
    final prompt = currentWordObj.getMeaning(activeLanguage);

    if (originalString.isEmpty) {
      Fimber.w('Empty word for question index: ${state.currentQuestionIndex}');
      return;
    }

    final newSeparatedChars = originalString.split('');
    final newControllers = List.generate(
      newSeparatedChars.length,
      (_) => TextEditingController(),
    );
    final newFocusNodes = List.generate(
      newSeparatedChars.length,
      (_) => FocusNode(),
    );

    // Identify non-space character indices
    final validIndexes = <int>[];
    for (int i = 0; i < newSeparatedChars.length; i++) {
      if (newSeparatedChars[i] != ' ') {
        validIndexes.add(i);
      }
    }

    // Determine number of empty slots (1 to 3)
    int numEmptyIndexes = min(_maxEmptyFields, validIndexes.length - 1);
    if (numEmptyIndexes <= 0) {
      numEmptyIndexes = _minEmptyFields;
    }
    final actualEmptyFields = min(numEmptyIndexes, validIndexes.length);

    final random = Random();
    final newEmptyIndexes = <int>[];
    while (newEmptyIndexes.length < actualEmptyFields) {
      final randomValidIndex = random.nextInt(validIndexes.length);
      final originalIndex = validIndexes[randomValidIndex];
      if (!newEmptyIndexes.contains(originalIndex)) {
        newEmptyIndexes.add(originalIndex);
      }
    }
    newEmptyIndexes.sort();

    // Create separated chars with blanks for empty indexes
    final finalSeparatedChars = List<String>.from(newSeparatedChars);
    for (final index in newEmptyIndexes) {
      finalSeparatedChars[index] = '';
    }

    emit(state.copyWith(
      separatedChars: finalSeparatedChars,
      controllers: newControllers,
      emptyIndexes: newEmptyIndexes,
      focusNodes: newFocusNodes,
      currentAnswer: originalString,
      currentPrompt: prompt,
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
    ));
  }

  /// Check the user's filled answer
  void checkAnswer({String? languageCode}) {
    if (state.emptyIndexes.isEmpty || state.controllers.isEmpty) {
      Fimber.w('Cannot check answer: missing controllers or empty indexes');
      return;
    }

    final currentWordObj = state.quizWords[state.currentQuestionIndex];
    final originalAnswer = currentWordObj.word;
    final completeAnswer = List<String>.from(originalAnswer.split(''));

    for (int i = 0; i < state.emptyIndexes.length; i++) {
      final emptyIndex = state.emptyIndexes[i];
      if (emptyIndex < state.controllers.length) {
        completeAnswer[emptyIndex] = state.controllers[emptyIndex].text;
      }
    }

    final userAnswer = completeAnswer.join('');
    final normalizedUser = removeDiacritics(userAnswer.toLowerCase().trim());
    final normalizedCorrect =
        removeDiacritics(originalAnswer.toLowerCase().trim());

    if (normalizedUser == normalizedCorrect) {
      emit(state.copyWith(
        isCorrect: true,
        isIncorrect: false,
        showAnswer: false,
      ));

      _moveToNextQuestion(languageCode: languageCode);
    } else {
      Vibration.vibrate(duration: _vibrationDuration);
      emit(state.copyWith(
        isCorrect: false,
        isIncorrect: true,
        showAnswer: false,
      ));
    }
  }

  /// Show the current correct answer
  void showCurrentAnswer() {
    if (state.quizWords.isEmpty ||
        state.currentQuestionIndex >= state.quizWords.length) {
      return;
    }

    final correctAnswer = state.quizWords[state.currentQuestionIndex].word;
    _audioPlayer.play(AssetSource('sounds/hintSound.mp3'));

    emit(state.copyWith(
      isCorrect: false,
      isIncorrect: false,
      showAnswer: true,
      currentAnswer: correctAnswer,
    ));
  }

  /// Move to next question
  void _moveToNextQuestion({String? languageCode}) {
    final nextIndex = state.currentQuestionIndex + 1;

    if (nextIndex < state.quizWords.length) {
      emit(state.copyWith(
        currentQuestionIndex: nextIndex,
        isCorrect: false,
        isIncorrect: false,
        showAnswer: false,
        isFinished: false,
      ));

      prepareQuestion(languageCode: languageCode);
    } else {
      emit(state.copyWith(
        isCorrect: false,
        isIncorrect: false,
        showAnswer: false,
        isFinished: true,
      ));
    }
  }

  /// Update prompt when active language changes
  void updateLanguage(String languageCode) {
    if (state.quizWords.isNotEmpty &&
        state.currentQuestionIndex < state.quizWords.length) {
      final currentWordObj = state.quizWords[state.currentQuestionIndex];
      final prompt = currentWordObj.getMeaning(languageCode);
      emit(state.copyWith(currentPrompt: prompt));
    }
  }

  /// Reset the quiz
  void resetQuiz() {
    emit(state.copyWith(
      currentQuestionIndex: 0,
      separatedChars: [],
      controllers: [],
      emptyIndexes: [],
      focusNodes: [],
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
      currentAnswer: null,
      currentPrompt: null,
    ));

    if (state.quizWords.isNotEmpty) {
      prepareQuestion();
    }
  }

  /// Update selected question value (for checkbox toggle)
  void updateValue(bool newValue, String word) {
    final newQuestions = List<String>.from(state.selectedQuestions);
    if (newValue) {
      if (!newQuestions.contains(word)) {
        newQuestions.add(word);
      }
    } else {
      newQuestions.remove(word);
    }
    emit(state.copyWith(selectedQuestions: newQuestions));
  }

  /// Check and clear if lesson changed
  void checkAndClearIfLessonChanged(String lessonTitle) {
    if (state.currentLessonTitle != null &&
        state.currentLessonTitle != lessonTitle) {
      clearSelectedQuestions();
      emit(state.copyWith(currentLessonTitle: lessonTitle));
    } else {
      emit(state.copyWith(currentLessonTitle: lessonTitle));
    }
  }

  /// Clear selected questions / legacy reset
  void clearSelectedQuestions() {
    emit(const QuizState());
  }

  void _disposeControllersAndFocusNodes() {
    for (final c in state.controllers) {
      try {
        c.dispose();
      } catch (_) {}
    }
    for (final f in state.focusNodes) {
      try {
        f.dispose();
      } catch (_) {}
    }
  }

  @override
  Future<void> close() {
    _disposeControllersAndFocusNodes();
    _audioPlayer.dispose();
    return super.close();
  }
}
