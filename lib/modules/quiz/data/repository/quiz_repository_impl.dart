import 'package:injectable/injectable.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/quiz/data/remote/quiz_remote_data_source.dart';
import 'package:audingo/modules/quiz/domain/entities/quiz_word.dart';
import 'package:audingo/modules/quiz/domain/repository/quiz_repository.dart';

@Injectable(as: QuizRepository)
class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDataSource _remoteDataSource;

  QuizRepositoryImpl(this._remoteDataSource);

  @override
  Result<List<QuizWord>> getEpisodeQuizWords(String episodeId) async {
    final result = await _remoteDataSource.getEpisodeQuizWords(episodeId);
    return result.fold(
      (failure) => Left(failure),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }
}
