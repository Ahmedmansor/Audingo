import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/domain/repository/subtitle_repository.dart';
import 'package:audingo/modules/listen/domain/usecases/get_subtitles_usecase.dart';
import 'package:audingo/modules/aj_hoge/domain/usecases/get_aj_section_subtitles_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetSubtitlesUsecase
@Injectable(as: GetSubtitlesUsecase)
class GetSubtitlesUsecaseImpl implements GetSubtitlesUsecase {
  final SubtitleRepository _repository;
  final GetAjSectionSubtitlesUsecase _getAjSectionSubtitlesUsecase;

  GetSubtitlesUsecaseImpl(
    this._repository,
    this._getAjSectionSubtitlesUsecase,
  );

  @override
  Result<List<Subtitle>> call(String educationItemId) {
    // Check if this is an AJ section ID (starts with "aj_section:" prefix)
    if (educationItemId.startsWith('aj_section:')) {
      final sectionId = educationItemId.substring('aj_section:'.length);
      return _getAjSectionSubtitlesUsecase.call(sectionId);
    }

    // Otherwise, use the regular subtitle repository
    return _repository.getSubtitlesByEducationItemId(educationItemId);
  }
}
