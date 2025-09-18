import 'package:audingo/adapters/app_shared_preferences.dart';
import 'package:audingo/core/tts/flutter_tts.dart';
import 'package:audingo/modules/settings/data/local_data_source/settings_local_data_source.dart';
import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:audingo/modules/settings/domain/entity/voice_mapping.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SettingsLocalDataSource)
class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final AppPrefs _appPrefs;
  final TtsService _ttsService;

  SettingsLocalDataSourceImpl(this._appPrefs, this._ttsService);

  // Predefined voice list
  static const List<RealVoices> _realVoices = [
    RealVoices(name: 'Stella', sex: 'Female', location: 'United Kingdom'),
    RealVoices(name: 'Serena', sex: 'Female', location: 'United States'),
    RealVoices(name: 'Hans', sex: 'Male', location: 'United Kingdom'),
    RealVoices(name: 'Diego', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Luna', sex: 'Female', location: 'United Kingdom'),
    RealVoices(name: 'Jack', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Maverick', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Leo', sex: 'Male', location: 'United Kingdom'),
    RealVoices(name: 'Aurora', sex: 'Female', location: 'United States'),
    RealVoices(name: 'Jasmine', sex: 'Female', location: 'United States'),
    RealVoices(name: 'Dana', sex: 'Female', location: 'United States'),
    RealVoices(name: 'Mateo', sex: 'Male', location: 'United Kingdom'),
    RealVoices(name: 'Sophia', sex: 'Female', location: 'United Kingdom'),
    RealVoices(name: 'Valeria', sex: 'Female', location: 'United States'),
    RealVoices(name: 'Marco', sex: 'Male', location: 'United Kingdom'),
    RealVoices(name: 'Bruno', sex: 'Male', location: 'United Kingdom'),
    RealVoices(name: 'Adam', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Marry', sex: 'Female', location: 'United States'),
    RealVoices(name: 'Porter', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Martin', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Alexa', sex: 'Female', location: 'United Kingdom'),
    RealVoices(name: 'Oliver', sex: 'Male', location: 'United States'),
    RealVoices(name: 'Emma', sex: 'Female', location: 'United Kingdom'),
    RealVoices(name: 'William', sex: 'Male', location: 'United States'),
  ];

  @override
  Future<List<RealVoices>> getRealVoices() async {
    return _realVoices;
  }

  @override
  Future<List<Map<dynamic, dynamic>>> getAvailableVoices() async {
    final availableVoices = await _ttsService.getVoices();
    return availableVoices
        .where((v) =>
            v['name'].toString().contains('en-gb') ||
            v['name'].toString().contains('en-us'))
        .cast<Map<dynamic, dynamic>>()
        .toList();
  }

  @override
  Future<List<VoiceMapping>> getVoiceMappings() async {
    final realVoices = _realVoices;
    final availableVoices = await getAvailableVoices();

    // Ensure we have matching lengths
    if (realVoices.length != availableVoices.length) {
      print(
          'WARNING: _realVoices length (${realVoices.length}) != availableVoices length (${availableVoices.length})');
    }

    // Smart mapping based on gender and voice characteristics
    final List<VoiceMapping> mappings = [];
    final List<bool> usedTtsVoices = List.filled(availableVoices.length, false);

    // First pass: Try to match by name similarity and gender
    for (int i = 0; i < realVoices.length; i++) {
      final realVoice = realVoices[i];
      int bestMatchIndex = -1;
      double bestScore = 0.0;

      for (int j = 0; j < availableVoices.length; j++) {
        if (usedTtsVoices[j]) continue;

        final ttsVoice = availableVoices[j];
        final ttsName = ttsVoice['name']?.toString().toLowerCase() ?? '';
        final realName = realVoice.name.toLowerCase();

        // Calculate match score based on name similarity and gender
        double score =
            _calculateVoiceMatchScore(realVoice, ttsVoice, realName, ttsName);

        if (score > bestScore) {
          bestScore = score;
          bestMatchIndex = j;
        }
      }

      // If we found a good match, use it
      if (bestMatchIndex != -1 && bestScore > 0.3) {
        usedTtsVoices[bestMatchIndex] = true;
        mappings.add(VoiceMapping(
          realVoice: realVoice,
          ttsVoice: availableVoices[bestMatchIndex].cast<String, dynamic>(),
          index: i,
        ));
      } else {
        // Fallback: find any unused voice of the same gender
        final fallbackIndex =
            _findFallbackVoice(realVoice, availableVoices, usedTtsVoices);
        if (fallbackIndex != -1) {
          usedTtsVoices[fallbackIndex] = true;
          mappings.add(VoiceMapping(
            realVoice: realVoice,
            ttsVoice: availableVoices[fallbackIndex].cast<String, dynamic>(),
            index: i,
          ));
        }
      }
    }

    return mappings;
  }

  double _calculateVoiceMatchScore(RealVoices realVoice,
      Map<dynamic, dynamic> ttsVoice, String realName, String ttsName) {
    double score = 0.0;

    // Gender matching (most important)
    final ttsGender = _detectTtsVoiceGender(ttsVoice);
    if (realVoice.sex.toLowerCase() == ttsGender.toLowerCase()) {
      score += 0.6; // High weight for gender match
    } else {
      score -= 0.3; // Penalty for gender mismatch
    }

    // Name similarity
    if (ttsName.contains(realName) || realName.contains(ttsName)) {
      score += 0.3;
    } else if (_hasSimilarSounds(realName, ttsName)) {
      score += 0.2;
    }

    // Location matching
    final ttsLocale = ttsVoice['locale']?.toString().toLowerCase() ?? '';
    if (realVoice.location.toLowerCase().contains('united kingdom') &&
        ttsLocale.contains('en-gb')) {
      score += 0.1;
    } else if (realVoice.location.toLowerCase().contains('united states') &&
        ttsLocale.contains('en-us')) {
      score += 0.1;
    }

    return score;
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

  bool _hasSimilarSounds(String name1, String name2) {
    // Simple phonetic similarity check
    final vowels1 = name1.replaceAll(RegExp(r'[^aeiou]'), '');
    final vowels2 = name2.replaceAll(RegExp(r'[^aeiou]'), '');
    return vowels1 == vowels2;
  }

  int _findFallbackVoice(RealVoices realVoice,
      List<Map<dynamic, dynamic>> availableVoices, List<bool> usedTtsVoices) {
    for (int i = 0; i < availableVoices.length; i++) {
      if (usedTtsVoices[i]) continue;

      final ttsGender = _detectTtsVoiceGender(availableVoices[i]);
      if (realVoice.sex.toLowerCase() == ttsGender.toLowerCase()) {
        return i;
      }
    }

    // If no gender match found, return any unused voice
    for (int i = 0; i < availableVoices.length; i++) {
      if (!usedTtsVoices[i]) {
        return i;
      }
    }

    return -1;
  }

  @override
  Future<Map<dynamic, dynamic>?> getCurrentVoice() async {
    // 1) Preferred: restore by persisted name/locale (stable across restarts)
    final savedVoice = _appPrefs.getJsonAsMap('selectedVoice');
    final availableVoices = await getAvailableVoices();

    if (savedVoice != null) {
      final String? savedName = savedVoice['name'] as String?;
      final String? savedLocale = savedVoice['locale'] as String?;

      if (savedName != null && savedLocale != null) {
        final match = availableVoices.cast<Map<dynamic, dynamic>>().firstWhere(
              (v) =>
                  (v['name']?.toString() == savedName) &&
                  (v['locale']?.toString() == savedLocale),
              orElse: () => {},
            );
        if (match.isNotEmpty) {
          return match;
        }
      }
    }

    // 2) Fallback: use stored index if present and valid
    final selectedVoiceIndex = _appPrefs.getIntVal('selectedVoiceIndex');
    if (selectedVoiceIndex < availableVoices.length) {
      return availableVoices[selectedVoiceIndex];
    }
    return null;
  }

  @override
  Future<int> getSelectedVoiceIndex() async {
    return _appPrefs.getIntVal('selectedVoiceIndex');
  }

  @override
  Future<double> getSpeechRate() async {
    return _appPrefs.getIntVal('speechRate').toDouble() / 100.0;
  }

  @override
  Future<void> saveCurrentVoice(Map<dynamic, dynamic> voice, int index) async {
    // Persist stable identifiers
    final String? name = voice['name']?.toString();
    final String? locale = voice['locale']?.toString();
    if (name != null && locale != null) {
      _appPrefs.setMapAsJson('selectedVoice', {
        'name': name,
        'locale': locale,
      });
    }

    // Backward compatibility
    _appPrefs.setIntVal('selectedVoiceIndex', index);
    _appPrefs.setIntVal('isSelectedVoiceItem', index);
  }

  @override
  Future<void> saveSpeechRate(double speechRate) async {
    _appPrefs.setIntVal('speechRate', (speechRate * 100).round());
  }

  // Debug method to see the actual voice mappings
  Future<void> debugVoiceMappings() async {
    final mappings = await getVoiceMappings();
    Fimber.d('=== VOICE MAPPING DEBUG ===');
    for (final mapping in mappings) {
      final ttsGender = _detectTtsVoiceGender(mapping.ttsVoice);
      Fimber.d(
          '${mapping.realVoice.name} (${mapping.realVoice.sex}) -> ${mapping.ttsName} (${ttsGender})');
    }
    Fimber.d('========================');
  }
}
