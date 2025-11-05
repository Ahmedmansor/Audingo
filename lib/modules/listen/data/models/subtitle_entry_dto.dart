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

  factory SubtitleEntryDto.fromJson(Map<String, dynamic> json) =>
      _$SubtitleEntryDtoFromJson(json);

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
    // Format: "00:00:10,200"
    final parts = time.split(':');
    final secondsParts = parts[2].split(',');
    return Duration(
      hours: int.parse(parts[0]),
      minutes: int.parse(parts[1]),
      seconds: int.parse(secondsParts[0]),
      milliseconds: int.parse(secondsParts[1]),
    );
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

  factory VocabularyItemDto.fromJson(Map<String, dynamic> json) =>
      _$VocabularyItemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$VocabularyItemDtoToJson(this);
}

