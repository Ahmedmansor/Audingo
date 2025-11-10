import 'dart:io';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/core/utils/network_error_detector.dart';
import 'package:audingo/modules/listen/data/models/subtitle_entry_dto.dart';
import 'package:audingo/modules/listen/data/remote/subtitle_remote_data_source.dart';

@Injectable(as: SubtitleRemoteDataSource)
class SubtitleRemoteDataSourceImpl implements SubtitleRemoteDataSource {
  final SupabaseClient _supabase;

  SubtitleRemoteDataSourceImpl(this._supabase);

  @override
  Result<List<SubtitleEntryDto>> getSubtitlesByEducationItemId(
      String educationItemId) async {
    try {
      // Fetch subtitle entries with their vocabulary items
      final response = await _supabase
          .from('subtitle_entries')
          .select('''
            *,
            vocabulary_items(*)
          ''')
          .eq('education_item_id', educationItemId)
          .order('order_index', ascending: true);

      if ((response as List).isEmpty) {
        Fimber.d(
            'No subtitle entries found for education_item_id: $educationItemId');
        return const Right([]);
      }

      final List<SubtitleEntryDto> subtitleEntries = [];

      for (final item in response as List) {
        try {
          // Parse vocabulary items - can be List, Map, or null
          List<VocabularyItemDto>? vocabItemsDto;
          final vocabItemsData = item['vocabulary_items'];
          if (vocabItemsData != null) {
            if (vocabItemsData is List && vocabItemsData.isNotEmpty) {
              vocabItemsDto = vocabItemsData
                  .map((v) {
                    try {
                      return VocabularyItemDto.fromJson(
                          v as Map<String, dynamic>);
                    } catch (e) {
                      Fimber.w('Error parsing vocabulary item: $e');
                      return null;
                    }
                  })
                  .whereType<VocabularyItemDto>()
                  .toList();
            } else if (vocabItemsData is Map) {
              // Handle single vocabulary item
              try {
                vocabItemsDto = [
                  VocabularyItemDto.fromJson(
                      vocabItemsData as Map<String, dynamic>)
                ];
              } catch (e) {
                Fimber.w('Error parsing single vocabulary item: $e');
              }
            }
          }

          // Create subtitle entry DTO
          final itemMap = item as Map<String, dynamic>;
          subtitleEntries.add(SubtitleEntryDto(
            id: itemMap['id'] as String,
            educationItemId: itemMap['education_item_id'] as String,
            startTime: itemMap['start_time'] as String,
            endTime: itemMap['end_time'] as String,
            englishLine: itemMap['english_line'] as String,
            arabicTranslation: itemMap['arabic_translation'] as String?,
            grammarNote: itemMap['grammar_note'] as String?,
            culturalNote: itemMap['cultural_note'] as String?,
            orderIndex: itemMap['order_index'] as int,
            vocabularyItems: vocabItemsDto,
          ));
        } catch (e, stackTrace) {
          Fimber.e('Error parsing subtitle entry: $e',
              ex: e, stacktrace: stackTrace);
          // Continue with next entry instead of failing completely
        }
      }

      return Right(subtitleEntries);
    } on SocketException catch (e, stackTrace) {
      Fimber.e('Network error loading subtitles: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on HttpException catch (e, stackTrace) {
      Fimber.e('HTTP error loading subtitles: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error loading subtitles: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load subtitles: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading subtitles from Supabase: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError = NetworkErrorDetector.isNetworkException(e) ||
          NetworkErrorDetector.isNetworkError(e.toString());
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure.failedToLoadData);
    }
  }
}
