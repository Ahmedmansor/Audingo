import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/domain/models/vocabulary.dart';

part 'subtitle_entry_dto.g.dart';

/// DTO for subtitle entry from Supabase
@JsonSerializable()
class SubtitleEntryDto {
  final String id;
  @JsonKey(name: 'education_item_id')
  final String educationItemId;
  @JsonKey(name: 'start_time')
  final String startTime;
  @JsonKey(name: 'end_time')
  final String endTime;
  @JsonKey(name: 'english_line')
  final String englishLine;
  @JsonKey(name: 'arabic_translation')
  final String? arabicTranslation;
  @JsonKey(name: 'grammar_note')
  final String? grammarNote;
  @JsonKey(name: 'cultural_note')
  final String? culturalNote;
  @JsonKey(name: 'order_index')
  final int orderIndex;
  @JsonKey(name: 'vocabulary_items')
  final List<VocabularyItemDto>? vocabularyItems;

  SubtitleEntryDto({
    required this.id,
    required this.educationItemId,
    required this.startTime,
    required this.endTime,
    required this.englishLine,
    this.arabicTranslation,
    this.grammarNote,
    this.culturalNote,
    required this.orderIndex,
    this.vocabularyItems,
  });

  factory SubtitleEntryDto.fromJson(Map<String, dynamic> json) {
    String? arabic;
    if (json['arabic_translation'] != null) {
      arabic = json['arabic_translation'] as String?;
    } else if (json['translations'] != null) {
      final translations = json['translations'];
      if (translations is Map) {
        final ar = translations['ar'];
        if (ar != null) {
          arabic = ar.toString();
        } else if (translations.isNotEmpty) {
          arabic = translations.values.firstOrNull?.toString();
        }
      } else if (translations is String) {
        arabic = translations;
      }
    }

    // Parse vocabulary items (from vocabulary_items or subtitle_words)
    List<VocabularyItemDto>? vocabItems;
    final rawVocab = json['vocabulary_items'];
    if (rawVocab is List) {
      vocabItems = rawVocab
          .map((v) =>
              VocabularyItemDto.fromJson(v as Map<String, dynamic>))
          .toList();
    } else if (json['subtitle_words'] is List) {
      vocabItems = (json['subtitle_words'] as List)
          .map<VocabularyItemDto?>((sw) {
            if (sw is Map && sw['words'] is Map) {
              return VocabularyItemDto.fromWordsMap(
                  sw['words'] as Map<String, dynamic>);
            }
            return null;
          })
          .whereType<VocabularyItemDto>()
          .toList();
    }

    return SubtitleEntryDto(
      id: json['id'] as String,
      educationItemId: (json['education_item_id'] ?? '') as String,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
      englishLine: json['english_line'] as String,
      arabicTranslation: arabic,
      grammarNote: json['grammar_note'] as String?,
      culturalNote: json['cultural_note'] as String?,
      orderIndex: (json['order_index'] as num?)?.toInt() ?? 0,
      vocabularyItems: vocabItems,
    );
  }

  Map<String, dynamic> toJson() => _$SubtitleEntryDtoToJson(this);

  /// Convert DTO to domain entity
  Subtitle toDomain() {
    final start = _parseDuration(startTime);
    final end = _parseDuration(endTime);

    return Subtitle(
      start: start,
      end: end,
      text: englishLine,
      arabicTranslation: arabicTranslation,
      grammarNote: grammarNote,
      vocabulary: vocabularyItems
          ?.map((vi) => Vocabulary(
                word: vi.word,
                arabic: vi.arabic,
                pronunciation: vi.pronunciation ?? '',
                examples: vi.examples,
              ))
          .toList(),
    );
  }

  Duration _parseDuration(String time) {
    try {
      // Format: "00:00:10,200" or "00:00:10.200"
      final cleanTime = time.replaceAll(',', '.');
      final parts = cleanTime.split(':');
      if (parts.length >= 3) {
        final secondsParts = parts[2].split('.');
        final seconds = int.tryParse(secondsParts[0]) ?? 0;
        int millis = 0;
        if (secondsParts.length > 1) {
          String millisStr = secondsParts[1];
          if (millisStr.length > 3) millisStr = millisStr.substring(0, 3);
          millis = int.tryParse(millisStr.padRight(3, '0')) ?? 0;
        }
        return Duration(
          hours: int.tryParse(parts[0]) ?? 0,
          minutes: int.tryParse(parts[1]) ?? 0,
          seconds: seconds,
          milliseconds: millis,
        );
      }
    } catch (_) {}
    return Duration.zero;
  }
}

/// DTO for vocabulary item from Supabase
@JsonSerializable()
class VocabularyItemDto {
  final String id;
  final String word;
  final String arabic;
  final String? pronunciation;
  final List<String>? examples;

  VocabularyItemDto({
    required this.id,
    required this.word,
    required this.arabic,
    this.pronunciation,
    this.examples,
  });

  factory VocabularyItemDto.fromJson(Map<String, dynamic> json) {
    // If json has "translations", parse using fromWordsMap
    if (json.containsKey('translations')) {
      return VocabularyItemDto.fromWordsMap(json);
    }

    return VocabularyItemDto(
      id: json['id'] as String,
      word: json['word'] as String,
      arabic: (json['arabic'] ?? '') as String,
      pronunciation: json['pronunciation'] as String?,
      examples: (json['examples'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  factory VocabularyItemDto.fromWordsMap(Map<String, dynamic> wordMap) {
    String arabicMeaning = '';
    List<String> examplesList = [];
    final translations = wordMap['translations'];
    if (translations is Map) {
      final ar = translations['ar'];
      if (ar is Map) {
        arabicMeaning = ar['meaning']?.toString() ?? '';
        final examples = ar['examples'];
        if (examples is List) {
          examplesList = examples.map((e) => e.toString()).toList();
        }
      } else if (ar is String) {
        arabicMeaning = ar;
      }
    }

    return VocabularyItemDto(
      id: wordMap['id']?.toString() ?? '',
      word: wordMap['word']?.toString() ?? '',
      arabic: arabicMeaning.isNotEmpty
          ? arabicMeaning
          : (wordMap['arabic']?.toString() ?? ''),
      pronunciation: wordMap['pronunciation']?.toString(),
      examples: examplesList.isNotEmpty ? examplesList : null,
    );
  }

  Map<String, dynamic> toJson() => _$VocabularyItemDtoToJson(this);
}


