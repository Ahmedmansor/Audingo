import 'package:audingo/adapters/app_shared_preferences.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ThemeCubit extends Cubit<ThemeState> {
  final AppPrefs _appPrefs;

  ThemeCubit(this._appPrefs) : super(const ThemeState()) {
    _loadThemePreference();
  }

  static ThemeCubit get(context) => BlocProvider.of(context);

  Future<void> _loadThemePreference() async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final isDark = _appPrefs.getBooleanVal('isDarkMode') ?? false;

      emit(state.copyWith(
        isDarkMode: isDark,
        isLoading: false,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> toggleTheme() async {
    try {
      emit(state.copyWith(
        isChanging: true,
        errorMessage: null,
      ));

      final newTheme = !state.isDarkMode;
      _appPrefs.setBooleanVal('isDarkMode', newTheme);

      emit(state.copyWith(
        isDarkMode: newTheme,
        isChanging: false,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isChanging: false,
        errorMessage: e.toString(),
      ));
    }
  }

  bool get isDarkMode => state.isDarkMode;
}
