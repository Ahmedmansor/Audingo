import 'package:freezed_annotation/freezed_annotation.dart';

part 'education_item.freezed.dart';

/// Domain entity representing an education item (song/lesson)
@freezed
class EducationItem with _$EducationItem {
  const factory EducationItem({
    required String id,
    required String title,
    String? image,
    required String songUrl,
    String? videoId,
    Map<String, String>?
        level, // Level distribution: {"A1": "5%", "A2": "10%", ...}
    String? category, // Content type: "song", "listening_time", etc.
    String?
        levelTag, // Primary CEFR level tag: "A1", "A2", "B1", "B2" (for filtering)
    required List<VocabularyWord> vocabularyWords,
    required List<String> questions,
    required List<String> answers,
  }) = _EducationItem;
}

/// Domain entity representing a vocabulary word
@freezed
class VocabularyWord with _$VocabularyWord {
  const factory VocabularyWord({
    required String id,
    required String arabic,
    required String english,
    String? example,
  }) = _VocabularyWord;
}
