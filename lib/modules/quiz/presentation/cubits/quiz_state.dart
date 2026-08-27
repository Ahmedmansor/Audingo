part of 'quiz_cubit.dart';

@freezed
class QuizState with _$QuizState {
  const factory QuizState({
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
    @Default([]) List<QuizWord> quizWords,
    @Default(0) int currentQuestionIndex,
    @Default([]) List<String> separatedChars,
    @Default([]) List<TextEditingController> controllers,
    @Default([]) List<int> emptyIndexes,
    @Default([]) List<FocusNode> focusNodes,
    @Default(false) bool isCorrect,
    @Default(false) bool isIncorrect,
    @Default(false) bool showAnswer,
    @Default(false) bool isFinished,
    String? currentAnswer,
    String? currentPrompt,
    String? currentLessonTitle,
    String? currentEducationItemId,
    // Legacy fields for backward compatibility during transition if needed
    @Default([]) List<String> selectedQuestions,
    @Default([]) List<String> selectedAnswers,
  }) = _QuizState;
}
