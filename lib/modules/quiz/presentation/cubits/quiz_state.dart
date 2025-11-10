part of 'quiz_cubit.dart';

@freezed
class QuizState with _$QuizState {
  const factory QuizState({
    required List<String> selectedQuestions,
    required List<String> selectedAnswers,
    required int currentQuestionIndex,
    required List<String> separatedChars,
    required List<TextEditingController> controllers,
    required List<int> emptyIndexes,
    required List<FocusNode> focusNodes,
    // Simple boolean flags instead of complex union types
    required bool isCorrect,
    required bool isIncorrect,
    required bool showAnswer,
    required bool isFinished,
    String? currentAnswer,
    String? currentLessonTitle,
  }) = _QuizState;
}
