import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

part 'listen_failure.freezed.dart';

@freezed
class ListenFailure extends Failure with _$ListenFailure {
  const factory ListenFailure.noInternetConnection() = _NoInternetConnection;
  const factory ListenFailure.failedToLoadAudio() = _FailedToLoadAudio;
  const factory ListenFailure.failedToDownloadAudio() = _FailedToDownloadAudio;
  const factory ListenFailure.failedToLoadSubtitles() = _FailedToLoadSubtitles;
  const factory ListenFailure.unknown() = _Unknown;

  const ListenFailure._() : super('');

  @override
  String get message {
    return when(
      noInternetConnection: () => Localization.keys.internetConnectionError,
      failedToLoadAudio: () => Localization.keys.errorLoadingSubtitles,
      failedToDownloadAudio: () => Localization.keys.errorLoadingSubtitles,
      failedToLoadSubtitles: () => Localization.keys.errorLoadingSubtitles,
      unknown: () => Localization.keys.unknownError,
    );
  }

  @override
  String toString() => message;
}
