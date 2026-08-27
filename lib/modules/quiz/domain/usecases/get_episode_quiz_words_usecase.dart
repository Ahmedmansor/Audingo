import 'package:injectable/injectable.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/quiz/domain/entities/quiz_word.dart';
import 'package:audingo/modules/quiz/domain/repository/quiz_repository.dart';

@injectable
class GetEpisodeQuizWordsUseCase {
  final QuizRepository _repository;

  GetEpisodeQuizWordsUseCase(this._repository);

  Result<List<QuizWord>> call(String episodeId) {
    return _repository.getEpisodeQuizWords(episodeId);
  }
}
