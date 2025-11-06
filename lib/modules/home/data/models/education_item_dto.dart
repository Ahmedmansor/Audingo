import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

part 'education_item_dto.g.dart';

/// DTO for education item from Supabase
@JsonSerializable()
class EducationItemDto {
  final String id;
  final String title;
  final String? image;
  final String songUrl;
  @JsonKey(name: 'video_id')
  final String? videoId;
  final Map<String, dynamic>? level;
  final String? category;
  @JsonKey(name: 'level_tag')
  final String? levelTag;
  @JsonKey(name: 'vocabulary_words')
  final List<VocabularyWordDto>? vocabularyWords;
  @JsonKey(name: 'quiz_items')
  final QuizItemsDto? quizItems;

  EducationItemDto({
    required this.id,
    required this.title,
    this.image,
    required this.songUrl,
    this.videoId,
    this.level,
    this.category,
    this.levelTag,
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
      songUrl: songUrl,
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

  factory QuizItemsDto.fromJson(Map<String, dynamic> json) =>
      _$QuizItemsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$QuizItemsDtoToJson(this);
}
