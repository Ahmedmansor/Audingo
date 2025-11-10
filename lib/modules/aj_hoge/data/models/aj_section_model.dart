import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_section.dart';

part 'aj_section_model.g.dart';

/// Data Transfer Object for AJ Section from Supabase
@JsonSerializable()
class AjSectionModel {
  final String id;
  @JsonKey(name: 'episode_id')
  final String episodeId;
  final String title;
  @JsonKey(name: 'audio_url')
  final String? audioUrl;
  @JsonKey(name: 'order_index')
  final int orderIndex;
  @JsonKey(name: 'subtitle_entries')
  final List<AjSubtitleEntryModel>? subtitleEntries;

  AjSectionModel({
    required this.id,
    required this.episodeId,
    required this.title,
    this.audioUrl,
    required this.orderIndex,
    this.subtitleEntries,
  });

  factory AjSectionModel.fromJson(Map<String, dynamic> json) =>
      _$AjSectionModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjSectionModelToJson(this);

  /// Convert DTO to domain entity
  AjSection toDomain() {
    return AjSection(
      id: id,
      episodeId: episodeId,
      title: title,
      audioUrl: audioUrl,
      orderIndex: orderIndex,
      subtitleEntries: subtitleEntries?.map((se) => se.toDomain()).toList(),
    );
  }
}

/// Data Transfer Object for AJ Subtitle Entry from Supabase
@JsonSerializable()
class AjSubtitleEntryModel {
  final String id;
  @JsonKey(name: 'section_id')
  final String sectionId;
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
  @JsonKey(name: 'vocabulary_items')
  final List<AjVocabularyItemModel>? vocabularyItems;

  AjSubtitleEntryModel({
    required this.id,
    required this.sectionId,
    required this.startTime,
    required this.endTime,
    required this.englishLine,
    this.arabicTranslation,
    this.grammarNote,
    this.culturalNote,
    this.vocabularyItems,
  });

  factory AjSubtitleEntryModel.fromJson(Map<String, dynamic> json) =>
      _$AjSubtitleEntryModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjSubtitleEntryModelToJson(this);

  /// Convert DTO to domain entity
  AjSubtitleEntry toDomain() {
    return AjSubtitleEntry(
      id: id,
      sectionId: sectionId,
      startTime: startTime,
      endTime: endTime,
      englishLine: englishLine,
      arabicTranslation: arabicTranslation,
      grammarNote: grammarNote,
      culturalNote: culturalNote,
      vocabulary: vocabularyItems?.map((vi) => vi.toDomain()).toList(),
    );
  }
}

/// Data Transfer Object for AJ Vocabulary Item from Supabase
@JsonSerializable()
class AjVocabularyItemModel {
  final String id;
  @JsonKey(name: 'subtitle_id')
  final String subtitleId;
  final String word;
  final String arabic;
  final String? pronunciation;
  final List<String>? examples;

  AjVocabularyItemModel({
    required this.id,
    required this.subtitleId,
    required this.word,
    required this.arabic,
    this.pronunciation,
    this.examples,
  });

  factory AjVocabularyItemModel.fromJson(Map<String, dynamic> json) =>
      _$AjVocabularyItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjVocabularyItemModelToJson(this);

  /// Convert DTO to domain entity
  AjVocabulary toDomain() {
    return AjVocabulary(
      word: word,
      arabic: arabic,
      pronunciation: pronunciation ?? '',
      examples: examples,
    );
  }
}
