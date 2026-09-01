import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/listen/data/models/subtitle_entry_dto.dart';

/// Remote data source interface for subtitle entries
abstract class SubtitleRemoteDataSource {
  /// Get subtitle entries by education item ID from Supabase
  Result<List<SubtitleEntryDto>> getSubtitlesByEducationItemId(String educationItemId);
}

