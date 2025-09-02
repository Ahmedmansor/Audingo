import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';

abstract class SettingsRepository {
  Future<List<RealVoices>> getRealVoices();
  Future<List<Map<dynamic, dynamic>>> getAvailableVoices();
  Future<List<VoiceMapping>> getVoiceMappings();
  Future<Map<dynamic, dynamic>?> getCurrentVoice();
  Future<int> getSelectedVoiceIndex();
  Future<double> getSpeechRate();

  Future<void> setVoice(Map<dynamic, dynamic> voice, int index);
  Future<void> setSpeed(double speed);
  Future<void> speak(String text);
  Future<void> stop();
  Future<void> pause();
}
