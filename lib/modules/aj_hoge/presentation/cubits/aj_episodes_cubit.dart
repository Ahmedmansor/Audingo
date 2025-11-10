import 'package:fimber/fimber.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/domain/usecases/get_aj_episodes_usecase.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_state.dart';

@injectable
class AjEpisodesCubit extends Cubit<AjEpisodesState> {
  final GetAjEpisodesUsecase _getAjEpisodesUsecase;

  AjEpisodesCubit(this._getAjEpisodesUsecase)
      : super(const AjEpisodesState.initial());

  static AjEpisodesCubit get(context) =>
      BlocProvider.of<AjEpisodesCubit>(context);

  /// Fetch all AJ episodes
  Future<void> fetchEpisodes() async {
    try {
      emit(const AjEpisodesState.loading());

      final result = await _getAjEpisodesUsecase.call();

      result.fold(
        (failure) => _handleError(failure.message),
        (episodes) => _handleSuccess(episodes),
      );
    } catch (e, stackTrace) {
      _handleException(e, stackTrace);
    }
  }

  void _handleSuccess(List<AjEpisode> episodes) {
    Fimber.d('Loaded ${episodes.length} AJ episodes');
    emit(AjEpisodesState.loaded(episodes: episodes));
  }

  void _handleError(String message) {
    Fimber.e('Error loading AJ episodes: $message');
    emit(AjEpisodesState.error(message: message));
  }

  void _handleException(Object error, StackTrace stackTrace) {
    Fimber.e('Unexpected error loading AJ episodes: $error',
        ex: error, stacktrace: stackTrace);
    emit(AjEpisodesState.error(
        message: Localization.keys.anUnexpectedErrorOccurred));
  }
}
