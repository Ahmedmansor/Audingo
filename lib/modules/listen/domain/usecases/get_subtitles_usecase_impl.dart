import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/domain/repository/subtitle_repository.dart';
import 'package:audingo/modules/listen/domain/usecases/get_subtitles_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetSubtitlesUsecase
@Injectable(as: GetSubtitlesUsecase)
class GetSubtitlesUsecaseImpl implements GetSubtitlesUsecase {
  final SubtitleRepository _repository;

  GetSubtitlesUsecaseImpl(this._repository);

  @override
  Result<List<Subtitle>> call(String educationItemId) {
    return _repository.getSubtitlesByEducationItemId(educationItemId);
  }
}
