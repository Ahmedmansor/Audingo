import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';

part 'aj_episodes_state.freezed.dart';

@freezed
class AjEpisodesState with _$AjEpisodesState {
  const factory AjEpisodesState.initial() = _Initial;
  const factory AjEpisodesState.loading() = _Loading;
  const factory AjEpisodesState.loaded({
    required List<AjEpisode> episodes,
  }) = _Loaded;
  const factory AjEpisodesState.error({
    required String message,
  }) = _Error;
}
