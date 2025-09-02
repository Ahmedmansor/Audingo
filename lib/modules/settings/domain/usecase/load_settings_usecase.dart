import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';

abstract class LoadSettingsUsecase {
  Future<LoadSettingsResult> call();
}

class LoadSettingsResult {
  final List<RealVoices> realVoices;
  final List<Map<dynamic, dynamic>> availableVoices;
  final List<VoiceMapping> voiceMappings;
  final Map<dynamic, dynamic>? currentVoice;
  final int selectedVoiceIndex;
  final double speechRate;

  LoadSettingsResult({
    required this.realVoices,
    required this.availableVoices,
    required this.voiceMappings,
    required this.currentVoice,
    required this.selectedVoiceIndex,
    required this.speechRate,
  });
}
