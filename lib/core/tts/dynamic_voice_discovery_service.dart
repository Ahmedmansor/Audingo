import 'package:audingo/core/tts/flutter_tts.dart';
import 'package:audingo/modules/settings/domain/entity/real_voices.dart';
import 'package:injectable/injectable.dart';

@singleton
class DynamicVoiceDiscoveryService {
  final TtsService _ttsService;

  DynamicVoiceDiscoveryService(this._ttsService);

  /// Discover available TTS voices dynamically if needed this in different  OS
  Future<List<Map<dynamic, dynamic>>> discoverAvailableVoices() async {
    try {
      final allVoices = await _ttsService.getVoices();

      // Filter for English voices only
      final englishVoices = allVoices
          .where((voice) {
            final name = voice['name']?.toString().toLowerCase() ?? '';
            return name.contains('en-gb') || name.contains('en-us');
          })
          .cast<Map<dynamic, dynamic>>()
          .toList();

      print('🔍 Discovered ${englishVoices.length} English TTS voices');
      return englishVoices;
    } catch (e) {
      print('❌ Failed to discover TTS voices: $e');
      return [];
    }
  }

  /// Generate dynamic voice list based on discovered TTS voices
  Future<List<RealVoices>> generateDynamicVoiceList() async {
    final availableVoices = await discoverAvailableVoices();

    if (availableVoices.isEmpty) {
      // Fallback to default voices if discovery fails
      return _getDefaultVoices();
    }

    final List<RealVoices> dynamicVoices = [];

    for (int i = 0; i < availableVoices.length; i++) {
      final voice = availableVoices[i];
      final voiceCode = _extractVoiceCode(voice['name']?.toString() ?? '');
      final gender = _detectVoiceGender(voiceCode);
      final location = _detectVoiceLocation(voice['name']?.toString() ?? '');

      dynamicVoices.add(RealVoices(
        name: _generateVoiceName(i, gender),
        sex: gender,
        location: location,
      ));
    }

    print('🎤 Generated ${dynamicVoices.length} dynamic voices');
    return dynamicVoices;
  }

  /// Extract voice code from TTS voice name
  String _extractVoiceCode(String ttsVoiceName) {
    final regex = RegExp(r'en-[a-z]{2}-x-([a-z]+)-(local|network)');
    final match = regex.firstMatch(ttsVoiceName.toLowerCase());
    return match?.group(1) ?? '';
  }

  /// Detect voice gender based on voice code
  String _detectVoiceGender(String voiceCode) {
    // Use the same accurate mapping we created earlier
    switch (voiceCode) {
      case 'gba':
        return 'Female';
      case 'gbb':
        return 'Male';
      case 'gbc':
        return 'Female';
      case 'gbd':
        return 'Male';
      case 'gbg':
        return 'Female';
      case 'rjs':
        return 'Male';
      case 'sfg':
        return 'Female';
      case 'tpf':
        return 'Female';
      case 'tpd':
        return 'Male';
      case 'tpc':
        return 'Female';
      case 'iom':
        return 'Male';
      case 'iob':
        return 'Female';
      case 'iol':
        return 'Male';
      case 'iog':
        return 'Female';
      default:
        // For unknown voices, use hash-based approach
        final hash = voiceCode.hashCode;
        return (hash % 2 == 0) ? 'Male' : 'Female';
    }
  }

  /// Detect voice location based on TTS voice name
  String _detectVoiceLocation(String ttsVoiceName) {
    if (ttsVoiceName.toLowerCase().contains('en-gb')) {
      return 'United Kingdom';
    } else if (ttsVoiceName.toLowerCase().contains('en-us')) {
      return 'United States';
    }
    return 'Unknown';
  }

  /// Generate a friendly voice name
  String _generateVoiceName(int index, String gender) {
    final maleNames = [
      'Alex',
      'David',
      'James',
      'John',
      'Michael',
      'Robert',
      'William',
      'Hans',
      'Diego',
      'Jack',
      'Maverick',
      'Leo',
      'Mateo',
      'Marco',
      'Bruno',
      'Adam',
      'Porter',
      'Martin',
      'Oliver',
      'William'
    ];
    final femaleNames = [
      'Sarah',
      'Jessica',
      'Amanda',
      'Jennifer',
      'Linda',
      'Patricia',
      'Elizabeth',
      'Stella',
      'Serena',
      'Luna',
      'Aurora',
      'Jasmine',
      'Dana',
      'Sophia',
      'Valeria',
      'Marry',
      'Alexa',
      'Emma'
    ];

    final names = gender == 'Male' ? maleNames : femaleNames;
    return names[index % names.length];
  }

  /// Get default voices as fallback
  List<RealVoices> _getDefaultVoices() {
    return [
      RealVoices(name: 'Stella', sex: 'Female', location: 'United Kingdom'),
      RealVoices(name: 'Serena', sex: 'Female', location: 'United States'),
      RealVoices(name: 'Hans', sex: 'Male', location: 'United Kingdom'),
      RealVoices(name: 'Diego', sex: 'Male', location: 'United States'),
      RealVoices(name: 'Luna', sex: 'Female', location: 'United Kingdom'),
      RealVoices(name: 'Jack', sex: 'Male', location: 'United States'),
    ];
  }
}
