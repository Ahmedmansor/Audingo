import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/domain/repository/aj_repository.dart';
import 'package:audingo/modules/aj_hoge/domain/usecases/get_aj_episodes_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetAjEpisodesUsecase
@Injectable(as: GetAjEpisodesUsecase)
class GetAjEpisodesUsecaseImpl implements GetAjEpisodesUsecase {
  final IAjRepository _repository;

  GetAjEpisodesUsecaseImpl(this._repository);

  @override
  Result<List<AjEpisode>> call() {
    return _repository.fetchAjEpisodes();
  }
}
