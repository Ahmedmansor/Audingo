import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/core/constants/app_constants.dart';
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

  factory AjSectionModel.fromJson(Map<String, dynamic> json) {
    List<AjSubtitleEntryModel>? entries;
    final rawEntries = json['subtitle_entries'] ?? json['aj_subtitle_entries'];
    if (rawEntries is List) {
      entries = rawEntries
          .map((e) => e is Map<String, dynamic>
              ? AjSubtitleEntryModel.fromJson(e)
              : (e is Map ? AjSubtitleEntryModel.fromJson(Map<String, dynamic>.from(e)) : null))
          .whereType<AjSubtitleEntryModel>()
          .toList();
    }

    return AjSectionModel(
      id: json['id'] as String,
      episodeId: (json['episode_id'] ?? '') as String,
      title: (json['title'] ?? '') as String,
      audioUrl: json['audio_url'] as String?,
      orderIndex: (json['order_index'] as num?)?.toInt() ?? 0,
      subtitleEntries: entries,
    );
  }

  Map<String, dynamic> toJson() => _$AjSectionModelToJson(this);

  /// Convert DTO to domain entity
  AjSection toDomain() {
    return AjSection(
      id: id,
      episodeId: episodeId,
      title: title,
      audioUrl: AppConstants.resolveAudioUrl(audioUrl),
      orderIndex: orderIndex,
      subtitleEntries:
          subtitleEntries?.map((se) => se.toDomain()).toList() ?? [],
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

  factory AjSubtitleEntryModel.fromJson(Map<String, dynamic> json) {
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

    List<AjVocabularyItemModel>? vocabItems;
    final rawVocab = json['vocabulary_items'] ?? json['aj_vocabulary_items'];
    if (rawVocab is List) {
      vocabItems = rawVocab
          .map((v) => v is Map<String, dynamic>
              ? AjVocabularyItemModel.fromJson(v)
              : (v is Map ? AjVocabularyItemModel.fromJson(Map<String, dynamic>.from(v)) : null))
          .whereType<AjVocabularyItemModel>()
          .toList();
    } else if (json['aj_subtitle_words'] is List) {
      vocabItems = (json['aj_subtitle_words'] as List)
          .map<AjVocabularyItemModel?>((sw) {
            if (sw is Map && sw['words'] is Map) {
              return AjVocabularyItemModel.fromWordsMap(
                Map<String, dynamic>.from(sw['words'] as Map),
                subtitleId: json['id']?.toString() ?? '',
              );
            }
            return null;
          })
          .whereType<AjVocabularyItemModel>()
          .toList();
    }

    return AjSubtitleEntryModel(
      id: json['id'] as String,
      sectionId: (json['section_id'] ?? '') as String,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
      englishLine: json['english_line'] as String,
      arabicTranslation: arabic,
      grammarNote: json['grammar_note'] as String?,
      culturalNote: json['cultural_note'] as String?,
      vocabularyItems: vocabItems,
    );
  }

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

  factory AjVocabularyItemModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('translations')) {
      return AjVocabularyItemModel.fromWordsMap(
        json,
        subtitleId: json['subtitle_id']?.toString() ?? '',
      );
    }

    return AjVocabularyItemModel(
      id: (json['id'] ?? '') as String,
      subtitleId: (json['subtitle_id'] ?? '') as String,
      word: (json['word'] ?? '') as String,
      arabic: (json['arabic'] ?? '') as String,
      pronunciation: json['pronunciation'] as String?,
      examples: (json['examples'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  factory AjVocabularyItemModel.fromWordsMap(
    Map<String, dynamic> wordMap, {
    String subtitleId = '',
  }) {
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

    return AjVocabularyItemModel(
      id: wordMap['id']?.toString() ?? '',
      subtitleId: subtitleId,
      word: wordMap['word']?.toString() ?? '',
      arabic: arabicMeaning.isNotEmpty
          ? arabicMeaning
          : (wordMap['arabic']?.toString() ?? ''),
      pronunciation: wordMap['pronunciation']?.toString(),
      examples: examplesList.isNotEmpty ? examplesList : null,
    );
  }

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

