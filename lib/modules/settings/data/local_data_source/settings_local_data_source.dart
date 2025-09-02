import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';

abstract class SettingsLocalDataSource {
  Future<List<RealVoices>> getRealVoices();
  Future<List<Map<dynamic, dynamic>>> getAvailableVoices();
  Future<List<VoiceMapping>> getVoiceMappings();
  Future<Map<dynamic, dynamic>?> getCurrentVoice();
  Future<int> getSelectedVoiceIndex();
  Future<double> getSpeechRate();
  Future<void> saveCurrentVoice(Map<dynamic, dynamic> voice, int index);
  Future<void> saveSpeechRate(double speechRate);
}
