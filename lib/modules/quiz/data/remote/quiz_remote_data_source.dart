import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/quiz/data/models/quiz_word_dto.dart';

abstract class QuizRemoteDataSource {
  /// Fetch lightweight quiz words for an episode using RPC function
  Result<List<QuizWordDto>> getEpisodeQuizWords(String episodeId);
}
