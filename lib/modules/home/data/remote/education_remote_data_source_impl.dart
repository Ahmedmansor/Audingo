import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/data/models/education_item_dto.dart';
import 'package:audingo/modules/home/data/remote/education_remote_data_source.dart';

@Injectable(as: EducationRemoteDataSource)
class EducationRemoteDataSourceImpl implements EducationRemoteDataSource {
  final SupabaseClient _supabase;

  static const _selectQuery = '''
    *,
    quiz_items(questions, answers),
    subtitle_entries(
      subtitle_words(
        words(id, word, part_of_speech, pronunciation, difficulty, audio_url, translations)
      )
    )
  ''';

  EducationRemoteDataSourceImpl(this._supabase);

  @override
  Result<List<EducationItemDto>> getEducationItems() async {
    try {
      final response = await _supabase
          .from('education_items')
          .select(_selectQuery)
          .order('created_at', ascending: false);

      if ((response as List).isEmpty) {
        Fimber.d('No education items found');
        return const Right([]);
      }

      return _parseEducationItems(response as List);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error fetching education items: $e',
          stacktrace: stackTrace);
      return Left(Failure('Failed to load education items: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching education items: $e',
          stacktrace: stackTrace);
      return const Left(Failure.failedToLoadData);
    }
  }

  @override
  Result<EducationItemDto> getEducationItemById(String id) async {
    try {
      final response = await _supabase
          .from('education_items')
          .select(_selectQuery)
          .eq('id', id)
          .single();

      Fimber.d('Education item found: $id');
      final dto = _parseSingleEducationItem(response);
      return Right(dto);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error fetching education item: $e',
          stacktrace: stackTrace);
      return Left(Failure('Failed to load education item: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching education item: $e',
          stacktrace: stackTrace);
      return const Left(Failure.failedToLoadData);
    }
  }

  @override
  Result<List<EducationItemDto>> getEducationItemsByCategory(
      String category) async {
    try {
      var query = _supabase.from('education_items').select(_selectQuery);

      if (category == 'listening_time' || category == 'listening') {
        query = query.or('category.eq.listening_time,category.eq.listening');
      } else {
        query = query.eq('category', category);
      }

      final response = await query.order('created_at', ascending: false);

      if ((response as List).isEmpty) {
        Fimber.d('No education items found for category: $category');
        return const Right([]);
      }

      return _parseEducationItems(response);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error fetching education items by category: $e',
          stacktrace: stackTrace);
      return Left(Failure('Failed to load education items: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching education items by category: $e',
          stacktrace: stackTrace);
      return const Left(Failure.failedToLoadData);
    }
  }

  @override
  Result<List<EducationItemDto>> getEducationItemsByCategoryAndLevel(
    String category,
    String levelTag,
  ) async {
    try {
      var query = _supabase.from('education_items').select(_selectQuery);

      if (category == 'listening_time' || category == 'listening') {
        query = query.or('category.eq.listening_time,category.eq.listening');
      } else {
        query = query.eq('category', category);
      }

      query = query.eq('level_tag', levelTag);

      final response = await query.order('created_at', ascending: false);

      if ((response as List).isEmpty) {
        Fimber.d(
            'No education items found for category: $category, level: $levelTag');
        return const Right([]);
      }

      return _parseEducationItems(response);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e(
          'Database error fetching education items by category and level: $e',
          stacktrace: stackTrace);
      return Left(Failure('Failed to load education items: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e(
          'Unexpected error fetching education items by category and level: $e',
          stacktrace: stackTrace);
      return const Left(Failure.failedToLoadData);
    }
  }

  EducationItemDto _parseSingleEducationItem(Map<String, dynamic> item) {
    // 1. Parse vocabulary words from legacy table or nested subtitle_entries -> subtitle_words -> words
    final List<VocabularyWordDto> vocabWordsDto = [];
    final Set<String> seenWordIds = {};

    final vocabWordsData = item['vocabulary_words'];
    if (vocabWordsData != null) {
      if (vocabWordsData is List) {
        for (final vw in vocabWordsData) {
          if (vw is Map<String, dynamic>) {
            vocabWordsDto.add(VocabularyWordDto.fromJson(vw));
          }
        }
      } else if (vocabWordsData is Map<String, dynamic>) {
        vocabWordsDto.add(VocabularyWordDto.fromJson(vocabWordsData));
      }
    }

    if (vocabWordsDto.isEmpty) {
      final subtitleEntries = item['subtitle_entries'];
      if (subtitleEntries is List) {
        for (final se in subtitleEntries) {
          if (se is Map && se['subtitle_words'] is List) {
            for (final sw in se['subtitle_words'] as List) {
              if (sw is Map && sw['words'] is Map) {
                final wordMap = sw['words'] as Map<String, dynamic>;
                final wordId = wordMap['id']?.toString() ?? '';
                if (wordId.isNotEmpty && !seenWordIds.contains(wordId)) {
                  seenWordIds.add(wordId);

                  String arabicMeaning = '';
                  String? exampleText;
                  final translations = wordMap['translations'];
                  if (translations is Map) {
                    final ar = translations['ar'];
                    if (ar is Map) {
                      arabicMeaning = ar['meaning']?.toString() ?? '';
                      final examples = ar['examples'];
                      if (examples is List && examples.isNotEmpty) {
                        exampleText = examples.first.toString();
                      }
                    } else if (ar is String) {
                      arabicMeaning = ar;
                    }
                  }

                  vocabWordsDto.add(VocabularyWordDto(
                    id: wordId,
                    arabic: arabicMeaning.isNotEmpty
                        ? arabicMeaning
                        : (wordMap['arabic']?.toString() ?? ''),
                    english: wordMap['word']?.toString() ??
                        (wordMap['english']?.toString() ?? ''),
                    example: exampleText ?? wordMap['example']?.toString(),
                  ));
                }
              }
            }
          }
        }
      }
    }

    // 2. Parse quiz items
    QuizItemsDto? quizItemsDto;
    final quizItemsData = item['quiz_items'];
    if (quizItemsData != null) {
      if (quizItemsData is List && quizItemsData.isNotEmpty) {
        quizItemsDto =
            QuizItemsDto.fromJson(quizItemsData.first as Map<String, dynamic>);
      } else if (quizItemsData is Map<String, dynamic>) {
        quizItemsDto = QuizItemsDto.fromJson(quizItemsData);
      }
    }

    return EducationItemDto(
      id: item['id'] as String,
      slug: item['slug'] as String?,
      title: item['title'] as String,
      image: item['image'] as String?,
      songUrl: (item['song_url'] ?? '') as String,
      videoId: item['video_id'] as String?,
      level: item['level'] as Map<String, dynamic>?,
      category: item['category'] as String?,
      levelTag: item['level_tag'] as String?,
      status: item['status'] as String?,
      vocabularyWords: vocabWordsDto,
      quizItems: quizItemsDto,
    );
  }

  /// Helper method to parse education items from Supabase response
  Result<List<EducationItemDto>> _parseEducationItems(List response) async {
    final List<EducationItemDto> items = [];
    for (final item in response) {
      try {
        if (item is Map<String, dynamic>) {
          items.add(_parseSingleEducationItem(item));
        }
      } catch (e, stackTrace) {
        Fimber.e('Error parsing education item: $e', stacktrace: stackTrace);
      }
    }

    return Right<Failure, List<EducationItemDto>>(items);
  }
}

