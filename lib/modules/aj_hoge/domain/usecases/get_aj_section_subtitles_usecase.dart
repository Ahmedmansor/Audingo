import 'package:audingo/core/typedefs/result.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';

/// Use case interface for getting subtitles for an AJ section
abstract class GetAjSectionSubtitlesUsecase {
  Result<List<Subtitle>> call(String sectionId);
}
