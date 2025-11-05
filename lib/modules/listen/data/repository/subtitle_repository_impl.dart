import 'package:injectable/injectable.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/domain/repository/subtitle_repository.dart';
import 'package:audingo/modules/listen/data/remote/subtitle_remote_data_source.dart';

/// Implementation of SubtitleRepository
@Injectable(as: SubtitleRepository)
class SubtitleRepositoryImpl implements SubtitleRepository {
  final SubtitleRemoteDataSource _remoteDataSource;

  SubtitleRepositoryImpl(this._remoteDataSource);

  @override
  Result<List<Subtitle>> getSubtitlesByEducationItemId(String educationItemId) async {
    final result = await _remoteDataSource.getSubtitlesByEducationItemId(educationItemId);
    
    return result.fold(
      (failure) => Left(failure),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }
}
