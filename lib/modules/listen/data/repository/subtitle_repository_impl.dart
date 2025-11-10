import 'package:injectable/injectable.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/utils/network_error_detector.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/domain/repository/subtitle_repository.dart';
import 'package:audingo/modules/listen/data/remote/subtitle_remote_data_source.dart';
import 'package:audingo/modules/listen/data/failure/listen_failure.dart';

/// Implementation of SubtitleRepository
@Injectable(as: SubtitleRepository)
class SubtitleRepositoryImpl implements SubtitleRepository {
  final SubtitleRemoteDataSource _remoteDataSource;

  SubtitleRepositoryImpl(this._remoteDataSource);

  @override
  Result<List<Subtitle>> getSubtitlesByEducationItemId(
      String educationItemId) async {
    final result =
        await _remoteDataSource.getSubtitlesByEducationItemId(educationItemId);

    return result.fold(
      (failure) => Left(_convertFailureToListenFailure(failure)),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }

  /// Convert generic Failure to ListenFailure
  ListenFailure _convertFailureToListenFailure(Failure failure) {
    if (failure == Failure.noInternetConnection) {
      return const ListenFailure.noInternetConnection();
    }

    // Use NetworkErrorDetector for clean network error detection
    if (NetworkErrorDetector.isNetworkError(failure.message)) {
      return const ListenFailure.noInternetConnection();
    }

    // Default to failed to load subtitles
    return const ListenFailure.failedToLoadSubtitles();
  }
}
