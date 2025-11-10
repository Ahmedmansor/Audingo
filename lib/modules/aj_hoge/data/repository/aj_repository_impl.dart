import 'package:injectable/injectable.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/aj_hoge/domain/repository/aj_repository.dart';
import 'package:audingo/modules/aj_hoge/data/remote/aj_remote_data_source.dart';

@LazySingleton(as: IAjRepository)
class AjRepositoryImpl implements IAjRepository {
  final IAjRemoteDataSource _remoteDataSource;

  AjRepositoryImpl(this._remoteDataSource);

  @override
  Result<List<AjEpisode>> fetchAjEpisodes() async {
    final result = await _remoteDataSource.fetchAjEpisodes();

    return result.fold(
      (failure) => Left(failure),
      (models) => Right(models.map((model) => model.toDomain()).toList()),
    );
  }

  @override
  Result<AjEpisodeDetail> fetchEpisodeDetails(String episodeId) async {
    final result = await _remoteDataSource.fetchEpisodeDetails(episodeId);

    return result.fold(
      (failure) => Left(failure),
      (model) => Right(model.toDomain()),
    );
  }

  @override
  Result<List<Subtitle>> getSubtitlesBySectionId(String sectionId) async {
    final result = await _remoteDataSource.getSubtitlesBySectionId(sectionId);

    return result.fold(
      (failure) => Left(failure),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }
}
