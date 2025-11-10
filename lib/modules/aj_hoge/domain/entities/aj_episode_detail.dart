import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_section.dart';

part 'aj_episode_detail.freezed.dart';

/// Domain entity representing an AJ Hoge episode with full details
@freezed
class AjEpisodeDetail with _$AjEpisodeDetail {
  const factory AjEpisodeDetail({
    required AjEpisode episode,
    required List<AjSection> sections,
    required List<AjVocabularyWord> vocabularyWords,
    required List<String> questions,
    required List<String> answers,
  }) = _AjEpisodeDetail;
}

/// Domain entity representing an AJ Hoge vocabulary word
@freezed
class AjVocabularyWord with _$AjVocabularyWord {
  const factory AjVocabularyWord({
    required String id,
    required String arabic,
    required String english,
    String? example,
  }) = _AjVocabularyWord;
}
