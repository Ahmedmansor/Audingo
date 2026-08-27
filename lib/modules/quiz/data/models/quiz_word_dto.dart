import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/core/constants/app_constants.dart';
import 'package:audingo/modules/quiz/domain/entities/quiz_word.dart';

part 'quiz_word_dto.g.dart';

/// DTO for quiz word returned by get_episode_quiz_words RPC
@JsonSerializable()
class QuizWordDto {
  final String id;
  final String word;
  @JsonKey(name: 'part_of_speech')
  final String partOfSpeech;
  final String? pronunciation;
  final String? difficulty;
  @JsonKey(name: 'audio_url')
  final String? audioUrl;
  final Map<String, dynamic> translations;

  QuizWordDto({
    required this.id,
    required this.word,
    required this.partOfSpeech,
    this.pronunciation,
    this.difficulty,
    this.audioUrl,
    required this.translations,
  });

  factory QuizWordDto.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> parsedTranslations = {};
    if (json['translations'] is Map) {
      parsedTranslations = Map<String, dynamic>.from(json['translations'] as Map);
    }

    return QuizWordDto(
      id: (json['id'] ?? '') as String,
      word: (json['word'] ?? '') as String,
      partOfSpeech: (json['part_of_speech'] ?? '') as String,
      pronunciation: json['pronunciation'] as String?,
      difficulty: json['difficulty']?.toString(),
      audioUrl: json['audio_url'] as String?,
      translations: parsedTranslations,
    );
  }

  Map<String, dynamic> toJson() => _$QuizWordDtoToJson(this);

  QuizWord toDomain() {
    return QuizWord(
      id: id,
      word: word,
      partOfSpeech: partOfSpeech,
      pronunciation: pronunciation,
      difficulty: difficulty,
      audioUrl: AppConstants.resolveAudioUrl(audioUrl),
      translations: translations,
    );
  }
}
