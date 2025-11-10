part of 'listen_cubit.dart';

@freezed
class ListenState with _$ListenState {
  const factory ListenState({
    // Data fields
    String? songUrl,
    List<Subtitle>? subtitles,
    String? title,
    @Default(0) int currentIndex,
    @Default(Duration.zero) Duration duration,
    @Default(Duration.zero) Duration position,
    @Default(false) bool isPlaying,
    @Default(1.0) double playbackRate,
    @Default(14.0) double fontSize,

    // State flags
    @Default(false) bool isLoading,
    @Default(false) bool isDownloading,
    @Default(false) bool hasError,
    ListenFailure? failure, // Use ListenFailure instead of errorMessage
  }) = _ListenState;
}
