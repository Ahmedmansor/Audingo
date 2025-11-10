import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/aj_hoge/domain/repository/aj_repository.dart';
import 'package:audingo/modules/aj_hoge/domain/usecases/get_aj_section_subtitles_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetAjSectionSubtitlesUsecase
@Injectable(as: GetAjSectionSubtitlesUsecase)
class GetAjSectionSubtitlesUsecaseImpl implements GetAjSectionSubtitlesUsecase {
  final IAjRepository _repository;

  GetAjSectionSubtitlesUsecaseImpl(this._repository);

  @override
  Result<List<Subtitle>> call(String sectionId) {
    return _repository.getSubtitlesBySectionId(sectionId);
  }
}
