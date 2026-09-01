import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';

/// Use case interface for getting all AJ episodes
abstract class GetAjEpisodesUsecase {
  Result<List<AjEpisode>> call();
}
