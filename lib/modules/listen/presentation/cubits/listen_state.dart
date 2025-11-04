part of 'listen_cubit.dart';

@freezed
class ListenState with _$ListenState {
  factory ListenState({
    String? title,
    String? songUrl,
    String? subtitleFile,
    @Default(<Subtitle>[]) List<Subtitle> subtitles,
    @Default(0) int currentIndex,
    @Default(Duration.zero) Duration duration,
    @Default(Duration.zero) Duration position,
    @Default(false) bool isPlaying,
    @Default(false) bool isLoading,
    @Default(1.0) double playbackRate,
    @Default(14.0) double fontSize,
    String? errorMessage,
  }) = _ListenState;
}
