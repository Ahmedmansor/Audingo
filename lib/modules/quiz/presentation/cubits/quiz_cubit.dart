import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:injectable/injectable.dart';
import 'package:remove_diacritic/remove_diacritic.dart';
import 'package:vibration/vibration.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fimber/fimber.dart';

part 'quiz_cubit.freezed.dart';
part 'quiz_state.dart';

@injectable
class QuizCubit extends Cubit<QuizState> {
  // Constants for better maintainability
  static const int _maxEmptyFields = 3;
  static const int _minEmptyFields = 1;
  static const int _vibrationDuration = 500;

  QuizCubit()
      : super(const QuizState(
          selectedQuestions: [],
          selectedAnswers: [],
          currentQuestionIndex: 0,
          separatedChars: [],
          controllers: [],
          emptyIndexes: [],
          focusNodes: [],
          isCorrect: false,
          isIncorrect: false,
          showAnswer: false,
          isFinished: false,
          currentLessonTitle: null,
        ));

  static QuizCubit get(context) => BlocProvider.of(context);

  // Audio player
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Simple flag-based approach - NO helper methods needed!

  // Add user Questions in selectedQuestions list using check box
  void updateValue(bool newValue, String word) {
    List<String> newQuestions = List.from(state.selectedQuestions);

    if (newValue) {
      // Check if word already exists to avoid duplicates
      if (!newQuestions.contains(word)) {
        newQuestions.add(word);
        Fimber.d('Added word: "$word"');
      }
    } else {
      newQuestions.remove(word);
    }

    // Simple state update - direct access to state properties
    emit(state.copyWith(
      selectedQuestions: newQuestions,
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
    ));
  }

  // Clear selected questions
  void clearSelectedQuestions() {
    emit(QuizState(
      selectedQuestions: [],
      selectedAnswers: [],
      currentQuestionIndex: 0,
      separatedChars: [],
      controllers: [],
      emptyIndexes: [],
      focusNodes: [],
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
      currentLessonTitle: state.currentLessonTitle,
    ));
  }

  // Check if lesson has changed and clear selected questions if needed
  void checkAndClearIfLessonChanged(String lessonTitle) {
    if (state.currentLessonTitle != null &&
        state.currentLessonTitle != lessonTitle) {
      // Lesson has changed, clear selected questions
      Fimber.d(
          'Lesson changed from "${state.currentLessonTitle}" to "$lessonTitle". Clearing selected questions.');
      emit(QuizState(
        selectedQuestions: [],
        selectedAnswers: [],
        currentQuestionIndex: 0,
        separatedChars: [],
        controllers: [],
        emptyIndexes: [],
        focusNodes: [],
        isCorrect: false,
        isIncorrect: false,
        showAnswer: false,
        isFinished: false,
        currentLessonTitle: lessonTitle,
      ));
    } else {
      // Update current lesson title only
      emit(state.copyWith(currentLessonTitle: lessonTitle));
    }
  }

  // Get answers for selected questions
  void getAnswersForSelectedQuestions({
    required List<String> allQuestions,
    required List<String> allAnswers,
  }) {
    if (state.selectedQuestions.isEmpty) {
      Fimber.w('No questions selected for quiz');
      return;
    }

    List<String> newAnswers = [];

    for (String question in state.selectedQuestions) {
      int index = allQuestions.indexOf(question);
      if (index != -1) {
        String answer = allAnswers[index];
        newAnswers.add(answer);
      } else {
        newAnswers.add("Answer not found");
        Fimber.w('Answer not found for question: "$question"');
      }
    }

    emit(state.copyWith(
      selectedAnswers: newAnswers,
      currentQuestionIndex: 0,
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
    ));

    if (newAnswers.isNotEmpty) {
      prepareString();
    }
  }

  // Prepare string for quiz
  void prepareString() {
    if (state.currentQuestionIndex >= state.selectedAnswers.length) {
      Fimber.e('Question index out of bounds: ${state.currentQuestionIndex}');
      return;
    }

    String originalString = state.selectedAnswers[state.currentQuestionIndex];
    if (originalString.isEmpty) {
      Fimber.w(
          'Empty answer string for question index: ${state.currentQuestionIndex}');
      return;
    }

    List<String> newSeparatedChars = originalString.split('');

    List<TextEditingController> newControllers = List.generate(
        newSeparatedChars.length, (index) => TextEditingController());

    // focusNodes to go to the next field
    List<FocusNode> newFocusNodes =
        List.generate(newSeparatedChars.length, (index) => FocusNode());

    // Count non-space characters to determine valid empty fields
    int nonSpaceChars = newSeparatedChars.where((char) => char != ' ').length;

    // Determine the number of empty indexes based on non-space characters
    int numEmptyIndexes = min(_maxEmptyFields, nonSpaceChars - 1);
    if (numEmptyIndexes <= 0) {
      numEmptyIndexes = _minEmptyFields; // Ensure at least one empty field
    }

    // Generate random indexes to leave empty (excluding spaces)
    Random random = Random();
    List<int> newEmptyIndexes = [];
    List<int> validIndexes = [];

    // Create list of valid indexes (excluding spaces)
    for (int i = 0; i < newSeparatedChars.length; i++) {
      if (newSeparatedChars[i] != ' ') {
        validIndexes.add(i);
      }
    }

    // Ensure we don't try to create more empty fields than valid characters
    int actualEmptyFields = min(numEmptyIndexes, validIndexes.length);

    while (newEmptyIndexes.length < actualEmptyFields) {
      int randomValidIndex = random.nextInt(validIndexes.length);
      int originalIndex = validIndexes[randomValidIndex];

      if (!newEmptyIndexes.contains(originalIndex)) {
        newEmptyIndexes.add(originalIndex);
      }
    }

    // Sort empty indexes for better UX
    newEmptyIndexes.sort();

    // Create new separated chars with empty spaces
    List<String> finalSeparatedChars = List.from(newSeparatedChars);
    for (int index in newEmptyIndexes) {
      finalSeparatedChars[index] = '';
    }

    emit(state.copyWith(
      separatedChars: finalSeparatedChars,
      controllers: newControllers,
      emptyIndexes: newEmptyIndexes,
      focusNodes: newFocusNodes,
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
    ));
  }

  // Check answer
  void checkAnswer() {
    // Validate state before proceeding
    if (state.emptyIndexes.isEmpty || state.controllers.isEmpty) {
      Fimber.w('Cannot check answer: missing controllers or empty indexes');
      return;
    }

    // Build user answer by combining filled characters + user input
    String userAnswer = '';

    // First, get the original answer with filled characters
    String originalAnswer = state.selectedAnswers[state.currentQuestionIndex];
    List<String> originalChars = originalAnswer.split('');

    // Create the complete answer by filling in user input
    List<String> completeAnswer = List.from(originalChars);

    // Fill in the empty indexes with user input
    for (int i = 0; i < state.emptyIndexes.length; i++) {
      int emptyIndex = state.emptyIndexes[i];
      if (emptyIndex < state.controllers.length) {
        String userInput = state.controllers[emptyIndex].text;
        completeAnswer[emptyIndex] = userInput;
      }
    }

    // Join the complete answer
    userAnswer = completeAnswer.join('');

    // Get correct answer
    String correctAnswer = state.selectedAnswers[state.currentQuestionIndex];

    // Normalize both answers for comparison
    String normalizedUserAnswer =
        removeDiacritics(userAnswer.toLowerCase().trim());
    String normalizedCorrectAnswer =
        removeDiacritics(correctAnswer.toLowerCase().trim());

    if (normalizedUserAnswer == normalizedCorrectAnswer) {
      // Correct answer
      // _audioPlayer.play(AssetSource('sounds/correct_answer.mp3')); // TODO: Add audio file

      emit(state.copyWith(
        isCorrect: true,
        isIncorrect: false,
        showAnswer: false,
        isFinished: false,
      ));

      // Move to next question immediately
      _moveToNextQuestion();
    } else {
      // Incorrect answer
      // _audioPlayer.play(AssetSource('sounds/wrong_answer.mp3')); // TODO: Add audio file
      Vibration.vibrate(duration: _vibrationDuration);

      emit(state.copyWith(
        isCorrect: false,
        isIncorrect: true,
        showAnswer: false,
        isFinished: false,
      ));
    }
  }

  // Show current answer
  void showCurrentAnswer() {
    if (state.currentQuestionIndex >= state.selectedAnswers.length) {
      Fimber.w('Cannot show answer: question index out of bounds');
      return;
    }

    String correctAnswer = state.selectedAnswers[state.currentQuestionIndex];
    if (correctAnswer.isEmpty) {
      Fimber.w('Cannot show answer: empty answer string');
      return;
    }

    _audioPlayer.play(AssetSource('sounds/hintSound.mp3'));

    emit(state.copyWith(
      isCorrect: false,
      isIncorrect: false,
      showAnswer: true,
      isFinished: false,
      currentAnswer: correctAnswer,
    ));
  }

  // Move to next question
  void _moveToNextQuestion() {
    int nextIndex = state.currentQuestionIndex + 1;

    if (nextIndex < state.selectedAnswers.length) {
      // Move to next question
      emit(state.copyWith(
        currentQuestionIndex: nextIndex,
        isCorrect: false,
        isIncorrect: false,
        showAnswer: false,
        isFinished: false,
      ));

      // Prepare string for next question
      prepareString();
    } else {
      // Quiz finished
      emit(state.copyWith(
        isCorrect: false,
        isIncorrect: false,
        showAnswer: false,
        isFinished: true,
      ));
    }
  }

  // Reset quiz
  void resetQuiz() {
    emit(QuizState(
      selectedQuestions: state.selectedQuestions,
      selectedAnswers: [],
      currentQuestionIndex: 0,
      separatedChars: [],
      controllers: [],
      emptyIndexes: [],
      focusNodes: [],
      isCorrect: false,
      isIncorrect: false,
      showAnswer: false,
      isFinished: false,
      currentLessonTitle: state.currentLessonTitle,
    ));
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
