import 'package:fimber/fimber.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_items_usecase.dart';
import 'package:audingo/modules/home/presentation/cubits/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetEducationItemsUsecase _getEducationItemsUsecase;

  HomeCubit(this._getEducationItemsUsecase) : super(const HomeState.initial());

  static HomeCubit get(context) => BlocProvider.of<HomeCubit>(context);

  /// Load all education items
  Future<void> loadEducationItems() async {
    try {
      emit(const HomeState.loading());

      final result = await _getEducationItemsUsecase.call();

      result.fold(
        (failure) {
          Fimber.e('Error loading education items: ${failure.message}');
          emit(HomeState.error(message: failure.message));
        },
        (educationItems) {
          Fimber.d('Loaded ${educationItems.length} education items');
          emit(HomeState.loaded(educationItems: educationItems));
        },
      );
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading education items: $e',
          ex: e, stacktrace: stackTrace);
      emit(HomeState.error(message: 'An unexpected error occurred'));
    }
  }

  /// Refresh education items
  Future<void> refresh() async {
    await loadEducationItems();
  }
}

