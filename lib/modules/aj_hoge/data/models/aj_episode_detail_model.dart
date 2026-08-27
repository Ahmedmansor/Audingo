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

  factory AjEpisodeDetailModel.fromJson(Map<String, dynamic> json) {
    // Parse episode
    final episode = json['episode'] != null
        ? AjEpisodeModel.fromJson(json['episode'] as Map<String, dynamic>)
        : AjEpisodeModel.fromJson(json);

    // Parse sections
    List<AjSectionModel>? sections;
    final rawSections = json['sections'] ?? json['aj_sections'];
    if (rawSections is List) {
      sections = rawSections
          .map((s) => s is Map<String, dynamic>
              ? AjSectionModel.fromJson(s)
              : (s is Map ? AjSectionModel.fromJson(Map<String, dynamic>.from(s)) : null))
          .whereType<AjSectionModel>()
          .toList();
    }

    // Parse quiz items
    AjQuizItemsModel? quizItems;
    final rawQuiz = json['quiz_items'] ?? json['aj_quiz_items'];
    if (rawQuiz != null) {
      if (rawQuiz is List && rawQuiz.isNotEmpty) {
        quizItems = AjQuizItemsModel.fromJson(
            rawQuiz.first as Map<String, dynamic>);
      } else if (rawQuiz is Map<String, dynamic>) {
        quizItems = AjQuizItemsModel.fromJson(rawQuiz);
      }
    }

    // Parse or aggregate vocabulary words
    List<AjVocabularyWordModel> vocabWords = [];
    final rawVocab = json['vocabulary_words'] ?? json['aj_vocabulary_words'];
    if (rawVocab is List) {
      vocabWords = rawVocab
          .map((v) => v is Map<String, dynamic>
              ? AjVocabularyWordModel.fromJson(v)
              : (v is Map ? AjVocabularyWordModel.fromJson(Map<String, dynamic>.from(v)) : null))
          .whereType<AjVocabularyWordModel>()
          .toList();
    }

    if (vocabWords.isEmpty && sections != null) {
      final Set<String> seenWords = {};
      int order = 0;
      for (final section in sections) {
        if (section.subtitleEntries != null) {
          for (final se in section.subtitleEntries!) {
            if (se.vocabularyItems != null) {
              for (final vi in se.vocabularyItems!) {
                final normalizedWord = vi.word.toLowerCase().trim();
                if (normalizedWord.isNotEmpty && !seenWords.contains(normalizedWord)) {
                  seenWords.add(normalizedWord);
                  vocabWords.add(AjVocabularyWordModel(
                    id: vi.id,
                    episodeId: episode.id,
                    arabic: vi.arabic,
                    english: vi.word,
                    example: vi.examples?.firstOrNull,
                    orderIndex: order++,
                  ));
                }
              }
            }
          }
        }
      }
    }

    return AjEpisodeDetailModel(
      episode: episode,
      sections: sections,
      vocabularyWords: vocabWords,
      quizItems: quizItems,
    );
  }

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

  factory AjQuizItemsModel.fromJson(Map<String, dynamic> json) {
    List<String> parsedQuestions = [];
    List<String> parsedAnswers = [];

    final rawQuestions = json['questions'];
    if (rawQuestions is List) {
      parsedQuestions = rawQuestions.map((e) => e.toString()).toList();
    } else if (rawQuestions is Map) {
      final arQuestions = rawQuestions['ar'] ?? rawQuestions.values.firstOrNull;
      if (arQuestions is List) {
        parsedQuestions = arQuestions.map((e) => e.toString()).toList();
      }
    }

    final rawAnswers = json['answers'];
    if (rawAnswers is List) {
      parsedAnswers = rawAnswers.map((e) => e.toString()).toList();
    } else if (rawAnswers is Map) {
      final arAnswers = rawAnswers['ar'] ?? rawAnswers.values.firstOrNull;
      if (arAnswers is List) {
        parsedAnswers = arAnswers.map((e) => e.toString()).toList();
      }
    }

    return AjQuizItemsModel(
      questions: parsedQuestions,
      answers: parsedAnswers,
    );
  }

  Map<String, dynamic> toJson() => _$AjQuizItemsModelToJson(this);
}

