import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/modules/aj_hoge/domain/repository/aj_repository.dart';
import 'package:audingo/modules/aj_hoge/domain/usecases/get_aj_episode_details_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetAjEpisodeDetailsUsecase
@Injectable(as: GetAjEpisodeDetailsUsecase)
class GetAjEpisodeDetailsUsecaseImpl implements GetAjEpisodeDetailsUsecase {
  final IAjRepository _repository;

  GetAjEpisodeDetailsUsecaseImpl(this._repository);

  @override
  Result<AjEpisodeDetail> call(String episodeId) {
    return _repository.fetchEpisodeDetails(episodeId);
  }
}
