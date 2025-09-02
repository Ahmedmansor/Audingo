import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_state.freezed.dart';

@freezed
class ThemeState with _$ThemeState {
  const factory ThemeState({
    @Default(false) bool isDarkMode,
    @Default(false) bool isLoading,
    @Default(false) bool isChanging,
    String? errorMessage,
  }) = _ThemeState;
}
