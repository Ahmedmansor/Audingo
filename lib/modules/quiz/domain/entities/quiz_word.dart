import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_word.freezed.dart';

/// Domain entity representing a word in the episode quiz
@freezed
class QuizWord with _$QuizWord {
  const QuizWord._();

  const factory QuizWord({
    required String id,
    required String word,
    required String partOfSpeech,
    String? pronunciation,
    String? difficulty,
    String? audioUrl,
    required Map<String, dynamic> translations,
  }) = _QuizWord;

  /// Get meaning for the active language code with fallback to 'ar' or first available
  String getMeaning(String languageCode) {
    final langData = translations[languageCode] ??
        translations['ar'] ??
        (translations.isNotEmpty ? translations.values.first : null);
    if (langData is Map) {
      return langData['meaning']?.toString() ?? '';
    } else if (langData is String) {
      return langData;
    }
    return '';
  }

  /// Get example sentences for the active language code
  List<String> getExamples(String languageCode) {
    final langData = translations[languageCode] ??
        translations['ar'] ??
        (translations.isNotEmpty ? translations.values.first : null);
    if (langData is Map && langData['examples'] is List) {
      return (langData['examples'] as List).map((e) => e.toString()).toList();
    }
    return [];
  }
}
