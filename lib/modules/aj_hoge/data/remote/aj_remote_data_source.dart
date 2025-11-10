import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_detail_model.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_model.dart';
import 'package:audingo/modules/listen/data/models/subtitle_entry_dto.dart';

/// Remote data source interface for AJ Hoge episodes
abstract class IAjRemoteDataSource {
  /// Get all AJ episodes from Supabase
  Result<List<AjEpisodeModel>> fetchAjEpisodes();

  /// Get episode details with sections and subtitle entries
  Result<AjEpisodeDetailModel> fetchEpisodeDetails(String episodeId);

  /// Get subtitles for a specific section
  Result<List<SubtitleEntryDto>> getSubtitlesBySectionId(String sectionId);
}
