import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static late final FlutterTts _flutterTts;
  static late final TtsService _instance;

  TtsService._internal() {
    _flutterTts = FlutterTts();
    _initializeTts();
  }

  factory TtsService() => _instance;

  static Future<void> initialize() async {
    _instance = TtsService._internal();
  }

  static TtsService get instance => _instance;

  Future<void> _initializeTts() async {
    await _flutterTts.setSharedInstance(true);
    await _flutterTts.setLanguage('en');
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setVolume(1.0);
  }

  Future<void> initializeWithLanguage(String languageCode) async {
    await _flutterTts.setLanguage(languageCode);
    await _flutterTts.isLanguageAvailable(languageCode);
  }

  Future<void> speak(String text) async {
    await _flutterTts.speak(text);
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }

  Future<void> pause() async {
    await _flutterTts.pause();
  }

  Future<void> setVoice(Map<String, String> voice) async {
    await _flutterTts.setVoice(voice);
  }

  Future<void> setSpeed(double speed) async {
    await _flutterTts.setSpeechRate(speed);
  }

  Future<List<dynamic>> getVoices() async {
    return await _flutterTts.getVoices;
  }

  FlutterTts get flutterTts => _flutterTts;
}
