import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';

/// Use case interface for getting episode details with sections
abstract class GetAjEpisodeDetailsUsecase {
  Result<AjEpisodeDetail> call(String episodeId);
}
