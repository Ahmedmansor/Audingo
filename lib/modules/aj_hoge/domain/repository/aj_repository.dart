import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';

/// Repository interface for AJ Hoge episodes
/// This is part of the domain layer and should not depend on data sources
abstract class IAjRepository {
  /// Get all AJ episodes
  Result<List<AjEpisode>> fetchAjEpisodes();

  /// Get episode details with sections, vocabulary words, and quiz
  Result<AjEpisodeDetail> fetchEpisodeDetails(String episodeId);

  /// Get subtitles for a specific section
  Result<List<Subtitle>> getSubtitlesBySectionId(String sectionId);
}
