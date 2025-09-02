import 'package:audingo/modules/settings/domain/entity/real_voices.dart';

class VoiceMapping {
  final RealVoices realVoice;
  final Map<String, dynamic> ttsVoice;
  final int index;

  VoiceMapping({
    required this.realVoice,
    required this.ttsVoice,
    required this.index,
  });

  String get displayName => realVoice.name;
  String get gender => realVoice.sex;
  String get location => realVoice.location;
  String get ttsName => ttsVoice['name'] ?? '';
  String get ttsLocale => ttsVoice['locale'] ?? '';
  String get ttsQuality => ttsVoice['quality'] ?? 'Standard';
}
