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

  EducationRemoteDataSourceImpl(this._supabase);

  @override
  Result<List<EducationItemDto>> getEducationItems() async {
    try {
      // Fetch education items with their related data
      final response = await _supabase.from('education_items').select('''
            *,
            vocabulary_words(*),
            quiz_items(questions, answers)
          ''').order('created_at', ascending: false);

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
      final response = await _supabase.from('education_items').select('''
            *,
            vocabulary_words(*),
            quiz_items(questions, answers)
          ''').eq('id', id).single();

      // Response is already checked by .single() which throws if not found
      Fimber.d('Education item found: $id');

      // Parse vocabulary words - can be List or null
      List<VocabularyWordDto>? vocabWordsDto;
      final vocabWordsData = response['vocabulary_words'];
      if (vocabWordsData != null) {
        if (vocabWordsData is List) {
          vocabWordsDto = vocabWordsData
              .map((vw) =>
                  VocabularyWordDto.fromJson(vw as Map<String, dynamic>))
              .toList();
        } else if (vocabWordsData is Map) {
          // Handle case where it's returned as a single object
          vocabWordsDto = [
            VocabularyWordDto.fromJson(vocabWordsData as Map<String, dynamic>)
          ];
        }
      }

      // Parse quiz items - can be List, Map, or null
      // Since quiz_items has UNIQUE constraint, it might return as Map
      QuizItemsDto? quizItemsDto;
      final quizItemsData = response['quiz_items'];
      if (quizItemsData != null) {
        Map<String, dynamic> quizItemMap;
        if (quizItemsData is List) {
          if (quizItemsData.isNotEmpty) {
            quizItemMap = quizItemsData.first as Map<String, dynamic>;
            quizItemsDto = QuizItemsDto.fromJson(quizItemMap);
          }
        } else if (quizItemsData is Map) {
          quizItemMap = quizItemsData as Map<String, dynamic>;
          quizItemsDto = QuizItemsDto.fromJson(quizItemMap);
        }
      }

      final educationItemDto = EducationItemDto(
        id: response['id'] as String,
        title: response['title'] as String,
        image: response['image'] as String?,
        songUrl: response['song_url'] as String,
        videoId: response['video_id'] as String?,
        level: response['level'] as Map<String, dynamic>?,
        category: response['category'] as String?,
        levelTag: response['level_tag'] as String?,
        vocabularyWords: vocabWordsDto,
        quizItems: quizItemsDto,
      );

      return Right(educationItemDto);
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
      final response = await _supabase.from('education_items').select('''
            *,
            vocabulary_words(*),
            quiz_items(questions, answers)
          ''').eq('category', category).order('created_at', ascending: false);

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
      final response = await _supabase
          .from('education_items')
          .select('''
            *,
            vocabulary_words(*),
            quiz_items(questions, answers)
          ''')
          .eq('category', category)
          .eq('level_tag', levelTag)
          .order('created_at', ascending: false);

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

  /// Helper method to parse education items from Supabase response
  Result<List<EducationItemDto>> _parseEducationItems(List response) async {
    final List<EducationItemDto> items = [];
    for (final item in response) {
      try {
        // Parse vocabulary words - can be List or null
        List<VocabularyWordDto>? vocabWordsDto;
        final vocabWordsData = item['vocabulary_words'];
        if (vocabWordsData != null) {
          if (vocabWordsData is List) {
            vocabWordsDto = vocabWordsData
                .map((vw) =>
                    VocabularyWordDto.fromJson(vw as Map<String, dynamic>))
                .toList();
          } else if (vocabWordsData is Map) {
            vocabWordsDto = [
              VocabularyWordDto.fromJson(vocabWordsData as Map<String, dynamic>)
            ];
          }
        }

        // Parse quiz items - can be List, Map, or null
        QuizItemsDto? quizItemsDto;
        final quizItemsData = item['quiz_items'];
        if (quizItemsData != null) {
          Map<String, dynamic> quizItemMap;
          if (quizItemsData is List) {
            if (quizItemsData.isNotEmpty) {
              quizItemMap = quizItemsData.first as Map<String, dynamic>;
              quizItemsDto = QuizItemsDto.fromJson(quizItemMap);
            }
          } else if (quizItemsData is Map) {
            quizItemMap = quizItemsData as Map<String, dynamic>;
            quizItemsDto = QuizItemsDto.fromJson(quizItemMap);
          }
        }

        // Create education item DTO
        final educationItemDto = EducationItemDto(
          id: item['id'] as String,
          title: item['title'] as String,
          image: item['image'] as String?,
          songUrl: item['song_url'] as String,
          videoId: item['video_id'] as String?,
          level: item['level'] as Map<String, dynamic>?,
          category: item['category'] as String?,
          levelTag: item['level_tag'] as String?,
          vocabularyWords: vocabWordsDto,
          quizItems: quizItemsDto,
        );

        items.add(educationItemDto);
      } catch (e, stackTrace) {
        Fimber.e('Error parsing education item: $e', stacktrace: stackTrace);
        // Continue with next item instead of failing completely
      }
    }

    return Right<Failure, List<EducationItemDto>>(items);
  }
}
