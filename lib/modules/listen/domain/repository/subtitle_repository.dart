import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';

/// Repository interface for subtitle operations
/// This is part of the domain layer and should not depend on data sources
abstract class SubtitleRepository {
  /// Get subtitle entries by education item ID from Supabase
  Result<List<Subtitle>> getSubtitlesByEducationItemId(String educationItemId);
}
