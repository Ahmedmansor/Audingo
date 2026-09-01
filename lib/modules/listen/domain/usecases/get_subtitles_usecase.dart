import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';

/// Use case interface for getting subtitles from Supabase
abstract class GetSubtitlesUsecase {
  Result<List<Subtitle>> call(String educationItemId);
}
