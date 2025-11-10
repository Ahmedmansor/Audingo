import 'package:freezed_annotation/freezed_annotation.dart';

part 'aj_section.freezed.dart';

/// Domain entity representing an AJ Hoge section
@freezed
class AjSection with _$AjSection {
  const factory AjSection({
    required String id,
    required String episodeId,
    required String title,
    String? audioUrl,
    required int orderIndex,
    List<AjSubtitleEntry>? subtitleEntries,
  }) = _AjSection;
}

/// Domain entity representing an AJ Hoge subtitle entry
@freezed
class AjSubtitleEntry with _$AjSubtitleEntry {
  const factory AjSubtitleEntry({
    required String id,
    required String sectionId,
    required String startTime,
    required String endTime,
    required String englishLine,
    String? arabicTranslation,
    String? grammarNote,
    String? culturalNote,
    List<AjVocabulary>? vocabulary,
  }) = _AjSubtitleEntry;
}

/// Domain entity representing an AJ Hoge vocabulary item
@freezed
class AjVocabulary with _$AjVocabulary {
  const factory AjVocabulary({
    required String word,
    required String arabic,
    required String pronunciation,
    List<String>? examples,
  }) = _AjVocabulary;
}
