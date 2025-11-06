import 'package:fimber/fimber.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_items_by_category_and_level_usecase.dart';
import 'package:audingo/modules/home/presentation/cubits/filtered_content_state.dart';

@injectable
class FilteredContentCubit extends Cubit<FilteredContentState> {
  final GetEducationItemsByCategoryAndLevelUseCase
      _getEducationItemsByCategoryAndLevelUseCase;

  FilteredContentCubit(this._getEducationItemsByCategoryAndLevelUseCase)
      : super(const FilteredContentState.initial());

  static FilteredContentCubit get(context) =>
      BlocProvider.of<FilteredContentCubit>(context);

  /// Load education items filtered by category and level
  Future<void> loadFilteredItems(String category, String levelTag) async {
    try {
      emit(const FilteredContentState.loading());

      final result = await _getEducationItemsByCategoryAndLevelUseCase.call(
        category,
        levelTag,
      );

      result.fold(
        (failure) {
          Fimber.e(
              'Error loading filtered education items: ${failure.message}');
          emit(FilteredContentState.error(message: failure.message));
        },
        (educationItems) {
          Fimber.d(
              'Loaded ${educationItems.length} filtered education items for category: $category, level: $levelTag');
          emit(FilteredContentState.loaded(educationItems: educationItems));
        },
      );
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading filtered education items: $e',
          ex: e, stacktrace: stackTrace);
      emit(const FilteredContentState.error(
          message: 'An unexpected error occurred'));
    }
  }

  /// Refresh filtered education items
  Future<void> refresh(String category, String levelTag) async {
    await loadFilteredItems(category, levelTag);
  }
}
