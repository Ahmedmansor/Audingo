import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';

part 'settings_state.freezed.dart';

@freezed
class SettingsState with _$SettingsState {
  const factory SettingsState({
    required List<RealVoices> realVoices,
    required List<Map> availableVoices,
    required List<VoiceMapping> voiceMappings,
    required Map? currentVoice,
    required int? selectedVoiceIndex,
    required bool isDarkMode,
    required double speechRate,
    @Default(false) bool isLoading,
    @Default(false) bool isVoiceChanging,
    @Default(false) bool isSpeedChanging,
    @Default(false) bool isThemeChanging,
    String? errorMessage,
  }) = _SettingsState;
}
