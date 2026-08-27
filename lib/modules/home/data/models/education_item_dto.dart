import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/core/constants/app_constants.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

part 'education_item_dto.g.dart';

/// DTO for education item from Supabase
@JsonSerializable()
class EducationItemDto {
  final String id;
  final String? slug;
  final String title;
  final String? image;
  @JsonKey(name: 'song_url')
  final String songUrl;
  @JsonKey(name: 'video_id')
  final String? videoId;
  final Map<String, dynamic>? level;
  final String? category;
  @JsonKey(name: 'level_tag')
  final String? levelTag;
  final String? status;
  @JsonKey(name: 'vocabulary_words')
  final List<VocabularyWordDto>? vocabularyWords;
  @JsonKey(name: 'quiz_items')
  final QuizItemsDto? quizItems;

  EducationItemDto({
    required this.id,
    this.slug,
    required this.title,
    this.image,
    required this.songUrl,
    this.videoId,
    this.level,
    this.category,
    this.levelTag,
    this.status,
    this.vocabularyWords,
    this.quizItems,
  });

  factory EducationItemDto.fromJson(Map<String, dynamic> json) =>
      _$EducationItemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$EducationItemDtoToJson(this);

  /// Convert DTO to domain entity
  EducationItem toDomain() {
    final levelMap =
        level?.map((key, value) => MapEntry(key, value.toString()));

    return EducationItem(
      id: id,
      title: title,
      image: image,
      songUrl: AppConstants.resolveAudioUrl(songUrl) ?? songUrl,
      videoId: videoId,
      level: levelMap,
      category: category,
      levelTag: levelTag,
      vocabularyWords: vocabularyWords
              ?.map((vw) => VocabularyWord(
                    id: vw.id,
                    arabic: vw.arabic,
                    english: vw.english,
                    example: vw.example,
                  ))
              .toList() ??
          [],
      questions: quizItems?.questions ?? [],
      answers: quizItems?.answers ?? [],
    );
  }
}

/// DTO for vocabulary word
@JsonSerializable()
class VocabularyWordDto {
  final String id;
  final String arabic;
  final String english;
  final String? example;

  VocabularyWordDto({
    required this.id,
    required this.arabic,
    required this.english,
    this.example,
  });

  factory VocabularyWordDto.fromJson(Map<String, dynamic> json) =>
      _$VocabularyWordDtoFromJson(json);

  Map<String, dynamic> toJson() => _$VocabularyWordDtoToJson(this);
}

/// DTO for quiz items
@JsonSerializable()
class QuizItemsDto {
  final List<String> questions;
  final List<String> answers;

  QuizItemsDto({
    required this.questions,
    required this.answers,
  });

  factory QuizItemsDto.fromJson(Map<String, dynamic> json) {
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

    return QuizItemsDto(
      questions: parsedQuestions,
      answers: parsedAnswers,
    );
  }

  Map<String, dynamic> toJson() => _$QuizItemsDtoToJson(this);
}

