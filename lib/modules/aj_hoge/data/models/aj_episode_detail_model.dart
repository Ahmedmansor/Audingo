import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_model.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_section_model.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';

part 'aj_episode_detail_model.g.dart';

/// Data Transfer Object for AJ Episode Detail with sections from Supabase
@JsonSerializable()
class AjEpisodeDetailModel {
  final AjEpisodeModel episode;
  @JsonKey(name: 'sections')
  final List<AjSectionModel>? sections;
  @JsonKey(name: 'vocabulary_words')
  final List<AjVocabularyWordModel>? vocabularyWords;
  @JsonKey(name: 'quiz_items')
  final AjQuizItemsModel? quizItems;

  AjEpisodeDetailModel({
    required this.episode,
    required this.sections,
    required this.vocabularyWords,
    this.quizItems,
  });

  factory AjEpisodeDetailModel.fromJson(Map<String, dynamic> json) =>
      _$AjEpisodeDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjEpisodeDetailModelToJson(this);

  /// Convert DTO to domain entity
  AjEpisodeDetail toDomain() {
    return AjEpisodeDetail(
      episode: episode.toDomain(),
      sections: sections?.map((s) => s.toDomain()).toList() ?? [],
      vocabularyWords:
          vocabularyWords?.map((vw) => vw.toDomain()).toList() ?? [],
      questions: quizItems?.questions ?? [],
      answers: quizItems?.answers ?? [],
    );
  }
}

/// Data Transfer Object for AJ Vocabulary Word from Supabase
@JsonSerializable()
class AjVocabularyWordModel {
  final String id;
  @JsonKey(name: 'episode_id')
  final String episodeId;
  final String arabic;
  final String english;
  final String? example;
  @JsonKey(name: 'order_index')
  final int orderIndex;

  AjVocabularyWordModel({
    required this.id,
    required this.episodeId,
    required this.arabic,
    required this.english,
    this.example,
    required this.orderIndex,
  });

  factory AjVocabularyWordModel.fromJson(Map<String, dynamic> json) =>
      _$AjVocabularyWordModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjVocabularyWordModelToJson(this);

  /// Convert DTO to domain entity
  AjVocabularyWord toDomain() {
    return AjVocabularyWord(
      id: id,
      arabic: arabic,
      english: english,
      example: example,
    );
  }
}

/// Data Transfer Object for AJ Quiz Items from Supabase
@JsonSerializable()
class AjQuizItemsModel {
  final List<String> questions;
  final List<String> answers;

  AjQuizItemsModel({
    required this.questions,
    required this.answers,
  });

  factory AjQuizItemsModel.fromJson(Map<String, dynamic> json) =>
      _$AjQuizItemsModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjQuizItemsModelToJson(this);
}
