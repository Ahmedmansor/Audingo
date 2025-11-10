import 'package:freezed_annotation/freezed_annotation.dart';

part 'aj_episode.freezed.dart';

/// Domain entity representing an AJ Hoge episode
@freezed
class AjEpisode with _$AjEpisode {
  const factory AjEpisode({
    required String id,
    required String title,
    String? image,
    String? levelTag,
  }) = _AjEpisode;
}
