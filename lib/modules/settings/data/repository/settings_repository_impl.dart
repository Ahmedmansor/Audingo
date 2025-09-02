import 'package:audingo/core/tts/flutter_tts.dart';
import 'package:audingo/modules/settings/data/local_data_source/settings_local_data_source.dart';
import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';
import 'package:audingo/modules/settings/domain/repository/settings_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource _localDataSource;
  final TtsService _ttsService;

  SettingsRepositoryImpl(this._localDataSource, this._ttsService);

  @override
  Future<List<RealVoices>> getRealVoices() async {
    return await _localDataSource.getRealVoices();
  }

  @override
  Future<List<Map<dynamic, dynamic>>> getAvailableVoices() async {
    return await _localDataSource.getAvailableVoices();
  }

  @override
  Future<List<VoiceMapping>> getVoiceMappings() async {
    return await _localDataSource.getVoiceMappings();
  }

  @override
  Future<Map<dynamic, dynamic>?> getCurrentVoice() async {
    return await _localDataSource.getCurrentVoice();
  }

  @override
  Future<int> getSelectedVoiceIndex() async {
    return await _localDataSource.getSelectedVoiceIndex();
  }

  @override
  Future<double> getSpeechRate() async {
    return await _localDataSource.getSpeechRate();
  }

  @override
  Future<void> setVoice(Map<dynamic, dynamic> voice, int index) async {
    await _ttsService
        .setVoice({"name": voice['name'], "locale": voice['locale']});
    await _localDataSource.saveCurrentVoice(voice, index);
  }

  @override
  Future<void> setSpeed(double speed) async {
    await _ttsService.setSpeed(speed);
    await _localDataSource.saveSpeechRate(speed);
  }

  @override
  Future<void> speak(String text) async {
    await _ttsService.speak(text);
  }

  @override
  Future<void> stop() async {
    await _ttsService.stop();
  }

  @override
  Future<void> pause() async {
    await _ttsService.pause();
  }
}
