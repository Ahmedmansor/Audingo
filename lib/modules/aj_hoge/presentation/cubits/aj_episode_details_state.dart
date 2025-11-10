import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';

part 'aj_episode_details_state.freezed.dart';

@freezed
class AjEpisodeDetailsState with _$AjEpisodeDetailsState {
  const factory AjEpisodeDetailsState.initial() = _Initial;
  const factory AjEpisodeDetailsState.loading() = _Loading;
  const factory AjEpisodeDetailsState.loaded({
    required AjEpisodeDetail episodeDetail,
  }) = _Loaded;
  const factory AjEpisodeDetailsState.error({
    required String message,
  }) = _Error;
}
