import 'package:audingo/modules/settings/domain/usecase/load_settings_usecase.dart';
import 'package:audingo/modules/settings/domain/usecase/set_voice_usecase.dart';
import 'package:audingo/modules/settings/domain/repository/settings_repository.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SettingsCubit extends Cubit<SettingsState> {
  final LoadSettingsUsecase _loadSettingsUsecase;
  final SetVoiceUsecase _setVoiceUsecase;
  final SettingsRepository _settingsRepository;

  SettingsCubit(
    this._loadSettingsUsecase,
    this._setVoiceUsecase,
    this._settingsRepository,
  ) : super(const SettingsState(
          realVoices: [],
          availableVoices: [],
          voiceMappings: [],
          currentVoice: null,
          selectedVoiceIndex: 0,
          isDarkMode: false,
          speechRate: 1.0,
          isLoading:
              false, // No loading since TTS is pre-initialized via @preResolve
        )) {
    _initializeSettings();
  }

  static SettingsCubit get(context) => BlocProvider.of(context);

  Future<void> _initializeSettings() async {
    try {
      // TTS is already initialized via @preResolve, so no loading needed
      final result = await _loadSettingsUsecase.call();

      emit(state.copyWith(
        realVoices: result.realVoices,
        availableVoices: result.availableVoices,
        voiceMappings: result.voiceMappings,
        currentVoice: result.currentVoice,
        selectedVoiceIndex: result.selectedVoiceIndex,
        speechRate: result.speechRate,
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

  Future<void> setVoice(Map voice, int index) async {
    try {
      emit(state.copyWith(
        isVoiceChanging: true,
        errorMessage: null,
      ));

      await _setVoiceUsecase.call(voice, index);

      emit(state.copyWith(
        currentVoice: voice,
        selectedVoiceIndex: index,
        isVoiceChanging: false,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isVoiceChanging: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> setSpeed(double speed) async {
    try {
      emit(state.copyWith(
        isSpeedChanging: true,
        errorMessage: null,
      ));

      await _settingsRepository.setSpeed(speed);

      emit(state.copyWith(
        speechRate: speed,
        isSpeedChanging: false,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isSpeedChanging: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> speak(String text) async {
    try {
      await _settingsRepository.speak(text);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> stop() async {
    try {
      await _settingsRepository.stop();
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> pause() async {
    try {
      await _settingsRepository.pause();
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
