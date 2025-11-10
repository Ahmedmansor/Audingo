import 'package:fimber/fimber.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_items_usecase.dart';
import 'package:audingo/modules/home/presentation/cubits/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetEducationItemsUsecase _getEducationItemsUsecase;
  bool _isLoading = false;

  HomeCubit(this._getEducationItemsUsecase) : super(const HomeState.initial());

  static HomeCubit get(context) => BlocProvider.of<HomeCubit>(context);

  /// Load all education items
  /// Prevents duplicate concurrent requests and reloads if already loaded
  Future<void> loadEducationItems() async {
    if (_shouldSkipLoading()) return;

    try {
      _isLoading = true;
      emit(const HomeState.loading());

      final result = await _getEducationItemsUsecase.call();

      result.fold(
        (failure) => _handleError(failure.message),
        (educationItems) => _handleSuccess(educationItems),
      );
    } catch (e, stackTrace) {
      _handleException(e, stackTrace);
    }
  }

  /// Refresh education items (forces reload)
  Future<void> refresh() async {
    _isLoading = false;
    await loadEducationItems();
  }

  bool _shouldSkipLoading() {
    if (_isLoading) {
      Fimber.d('loadEducationItems already in progress, skipping...');
      return true;
    }

    if (_isAlreadyLoaded()) {
      Fimber.d('Education items already loaded, skipping...');
      return true;
    }

    return false;
  }

  bool _isAlreadyLoaded() {
    return state.maybeWhen(
      loaded: (_) => true,
      orElse: () => false,
    );
  }

  void _handleSuccess(List<EducationItem> educationItems) {
    _isLoading = false;
    Fimber.d('Loaded ${educationItems.length} education items');
    emit(HomeState.loaded(educationItems: educationItems));
  }

  void _handleError(String message) {
    _isLoading = false;
    Fimber.e('Error loading education items: $message');
    emit(HomeState.error(message: message));
  }

  void _handleException(Object error, StackTrace stackTrace) {
    _isLoading = false;
    Fimber.e(
      'Unexpected error loading education items: $error',
      ex: error,
      stacktrace: stackTrace,
    );
    emit(const HomeState.error(message: 'An unexpected error occurred'));
  }
}
