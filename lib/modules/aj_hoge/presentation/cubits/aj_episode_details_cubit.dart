import 'package:fimber/fimber.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/modules/aj_hoge/domain/usecases/get_aj_episode_details_usecase.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episode_details_state.dart';

@injectable
class AjEpisodeDetailsCubit extends Cubit<AjEpisodeDetailsState> {
  final GetAjEpisodeDetailsUsecase _getEpisodeDetailsUsecase;

  AjEpisodeDetailsCubit(this._getEpisodeDetailsUsecase)
      : super(const AjEpisodeDetailsState.initial());

  static AjEpisodeDetailsCubit get(context) =>
      BlocProvider.of<AjEpisodeDetailsCubit>(context);

  /// Fetch episode details with sections, vocabulary, and quiz
  Future<void> fetchEpisodeDetails(String episodeId) async {
    try {
      emit(const AjEpisodeDetailsState.loading());

      final result = await _getEpisodeDetailsUsecase.call(episodeId);

      result.fold(
        (failure) {
          Fimber.e('Error loading episode details: ${failure.message}');
          emit(AjEpisodeDetailsState.error(message: failure.message));
        },
        (episodeDetail) {
          Fimber.d('Loaded episode details: ${episodeDetail.episode.title}');
          emit(AjEpisodeDetailsState.loaded(episodeDetail: episodeDetail));
        },
      );
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading episode details: $e',
          ex: e, stacktrace: stackTrace);
      emit(const AjEpisodeDetailsState.error(
          message: 'An unexpected error occurred'));
    }
  }
}
