import 'package:audingo/core/tts/flutter_tts.dart';
import 'package:audingo/modules/settings/domain/repository/settings_repository.dart';
import 'package:audingo/modules/settings/domain/usecase/load_settings_usecase.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoadSettingsUsecase)
class LoadSettingsUsecaseImpl implements LoadSettingsUsecase {
  final SettingsRepository _repository;
  final TtsService _ttsService;

  LoadSettingsUsecaseImpl(this._repository, this._ttsService);

  @override
  Future<LoadSettingsResult> call() async {
    // Initialize TTS
    await _ttsService.initializeWithLanguage('en');

    // Load all settings data
    final realVoices = await _repository.getRealVoices();
    final availableVoices = await _repository.getAvailableVoices();
    final voiceMappings = await _repository.getVoiceMappings();
    final currentVoice = await _repository.getCurrentVoice();
    final selectedVoiceIndex = await _repository.getSelectedVoiceIndex();
    final speechRate = await _repository.getSpeechRate();

    // Debug: Print voice mappings to see the smart mapping in action
    for (final mapping in voiceMappings) {
      final ttsGender = _detectTtsVoiceGender(mapping.ttsVoice);
      Fimber.d(
          '${mapping.realVoice.name} (${mapping.realVoice.sex}) -> ${mapping.ttsName} ($ttsGender)');
    }

    // Set current voice if available
    if (currentVoice != null) {
      await _ttsService.setVoice(
          {"name": currentVoice['name'], "locale": currentVoice['locale']});
    }

    return LoadSettingsResult(
      realVoices: realVoices,
      availableVoices: availableVoices,
      voiceMappings: voiceMappings,
      currentVoice: currentVoice,
      selectedVoiceIndex: selectedVoiceIndex,
      speechRate: speechRate,
    );
  }

  String _detectTtsVoiceGender(Map<dynamic, dynamic> ttsVoice) {
    final name = ttsVoice['name']?.toString().toLowerCase() ?? '';

    // Extract voice code from TTS voice name (e.g., "gba" from "en-gb-x-gba-local")
    final voiceCode = _extractVoiceCode(name);

    // Accurate TTS voice code to gender mapping based on actual voice testing
    if (voiceCode.isNotEmpty) {
      return _getActualVoiceGender(voiceCode);
    }

    // Fallback for unknown voice codes - use hash-based approach
    final hash = name.hashCode;
    return (hash % 2 == 0) ? 'Male' : 'Female';
  }

  String _extractVoiceCode(String ttsVoiceName) {
    // Extract voice code from patterns like "en-gb-x-gba-local" or "en-us-x-tpf-network"
    final regex = RegExp(r'en-[a-z]{2}-x-([a-z]+)-(local|network)');
    final match = regex.firstMatch(ttsVoiceName);
    return match?.group(1) ?? '';
  }

  String _getActualVoiceGender(String voiceCode) {
    // Accurate TTS voice code to gender mapping based on actual voice testing
    // This mapping is based on real testing of the TTS voices

    switch (voiceCode) {
      // UK voices (en-gb)
      case 'gba':
        return 'Female'; // Stella -> Female
      case 'gbb':
        return 'Male'; // Hans -> Male
      case 'gbc':
        return 'Female'; // Marco/Bruno -> Female (user reported female voice)
      case 'gbd':
        return 'Male'; // Sophia/Alexa -> Male (user reported male voice)
      case 'gbg':
        return 'Female'; // Luna -> Female
      case 'rjs':
        return 'Male'; // Leo -> Male

      // US voices (en-us)
      case 'sfg':
        return 'Female'; // Serena/Aurora -> Female
      case 'tpf':
        return 'Female'; // Diego/Oliver -> Female (user reported female voice)
      case 'tpd':
        return 'Male'; // Jack/Porter -> Male
      case 'tpc':
        return 'Female'; // Dana -> Female
      case 'iom':
        return 'Male'; // Maverick/Adam -> Male
      case 'iob':
        return 'Female'; // Jasmine/Valeria -> Female
      case 'iol':
        return 'Male'; // Marry -> Male (user reported male voice)
      case 'iog':
        return 'Female'; // Martin/William -> Female (user reported female voice)

      // Default fallback - use hash-based approach for unknown voices
      default:
        final hash = voiceCode.hashCode;
        return (hash % 2 == 0) ? 'Male' : 'Female';
    }
  }
}
