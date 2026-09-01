import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/quiz/domain/entities/quiz_word.dart';

abstract class QuizRepository {
  Result<List<QuizWord>> getEpisodeQuizWords(String episodeId);
}
