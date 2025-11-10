import 'dart:io';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/core/utils/network_error_detector.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_model.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_detail_model.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_section_model.dart';
import 'package:audingo/modules/listen/data/models/subtitle_entry_dto.dart';
import 'package:audingo/modules/aj_hoge/data/remote/aj_remote_data_source.dart';

@LazySingleton(as: IAjRemoteDataSource)
class AjRemoteDataSourceImpl implements IAjRemoteDataSource {
  final SupabaseClient _supabase;

  AjRemoteDataSourceImpl(this._supabase);

  @override
  Result<List<AjEpisodeModel>> fetchAjEpisodes() async {
    try {
      // Fetch all AJ episodes from Supabase
      final response = await _supabase
          .from('aj_episodes')
          .select()
          .order('created_at', ascending: false);

      if ((response as List).isEmpty) {
        Fimber.d('No AJ episodes found');
        return const Right([]);
      }

      // Parse the response into AjEpisodeModel list
      final episodes = (response as List)
          .map((json) => AjEpisodeModel.fromJson(json as Map<String, dynamic>))
          .toList();

      Fimber.d('Fetched ${episodes.length} AJ episodes');
      return Right(episodes);
    } on SocketException catch (e, stackTrace) {
      Fimber.e('Network error fetching AJ episodes: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on HttpException catch (e, stackTrace) {
      Fimber.e('HTTP error fetching AJ episodes: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error fetching AJ episodes: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load AJ episodes: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching AJ episodes: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError = NetworkErrorDetector.isNetworkException(e) ||
          NetworkErrorDetector.isNetworkError(e.toString());
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure.failedToLoadData);
    }
  }

  @override
  Result<AjEpisodeDetailModel> fetchEpisodeDetails(String episodeId) async {
    try {
      // Fetch episode with sections, vocabulary words, and quiz
      final response = await _supabase.from('aj_episodes').select('''
            *,
            aj_sections(
              *,
              aj_subtitle_entries(
                *,
                aj_vocabulary_items(*)
              )
            ),
            aj_vocabulary_words(*),
            aj_quiz_items(questions, answers)
          ''').eq('id', episodeId).single();

      // Parse the response
      final episodeJson = response;

      // Parse episode
      final episode = AjEpisodeModel.fromJson(episodeJson);

      // Parse sections with subtitle entries
      final sectionsData = episodeJson['aj_sections'] as List?;
      Fimber.d('Found ${sectionsData?.length ?? 0} sections in response');
      final List<AjSectionModel> sections = sectionsData != null
          ? sectionsData
              .map<AjSectionModel?>((sectionJson) {
                try {
                  // Ensure sectionJson is a Map
                  if (sectionJson is! Map<String, dynamic>) {
                    Fimber.w(
                        'Section is not a Map: ${sectionJson.runtimeType}');
                    return null;
                  }

                  final sectionMap = Map<String, dynamic>.from(sectionJson);

                  // Parse subtitle entries for this section
                  // Keep them as raw JSON maps, don't parse to models yet
                  final subtitleEntriesData =
                      sectionMap['aj_subtitle_entries'] as List?;
                  List<Map<String, dynamic>>? subtitleEntriesJson;

                  if (subtitleEntriesData != null) {
                    subtitleEntriesJson = subtitleEntriesData
                        .map<Map<String, dynamic>?>((seJson) {
                          try {
                            // Ensure seJson is a Map
                            if (seJson is! Map<String, dynamic>) {
                              Fimber.w(
                                  'Subtitle entry is not a Map: ${seJson.runtimeType}');
                              return null;
                            }

                            final seMap = Map<String, dynamic>.from(seJson);

                            // Handle vocabulary items - keep them as raw JSON maps
                            // Don't parse to models yet, let fromJson handle it
                            final vocabItemsData = seMap['aj_vocabulary_items'];
                            List<Map<String, dynamic>>? vocabItemsJson;

                            if (vocabItemsData != null) {
                              if (vocabItemsData is List) {
                                vocabItemsJson = vocabItemsData
                                    .map<Map<String, dynamic>?>((viJson) {
                                      try {
                                        // Keep as Map, don't parse to model
                                        if (viJson is Map<String, dynamic>) {
                                          return viJson;
                                        } else if (viJson is Map) {
                                          return Map<String, dynamic>.from(
                                              viJson);
                                        } else {
                                          Fimber.w(
                                              'Vocabulary item is not a Map: ${viJson.runtimeType}');
                                          return null;
                                        }
                                      } catch (e, stackTrace) {
                                        Fimber.w(
                                            'Error processing vocabulary item: $e',
                                            stacktrace: stackTrace);
                                        return null;
                                      }
                                    })
                                    .whereType<Map<String, dynamic>>()
                                    .toList();
                              } else {
                                Fimber.w(
                                    'Vocabulary items is not a List: ${vocabItemsData.runtimeType}');
                              }
                            }

                            // Remove the aj_vocabulary_items key and add vocabulary_items
                            // Keep as raw JSON maps for fromJson to parse
                            seMap.remove('aj_vocabulary_items');
                            seMap['vocabulary_items'] = vocabItemsJson;

                            // Debug: Log the type of vocabulary_items
                            if (vocabItemsJson != null &&
                                vocabItemsJson.isNotEmpty) {
                              Fimber.d(
                                  'Vocabulary items type: ${vocabItemsJson.first.runtimeType}');
                            }

                            return seMap;
                          } catch (e, stackTrace) {
                            Fimber.w('Error processing subtitle entry: $e',
                                stacktrace: stackTrace);
                            return null;
                          }
                        })
                        .whereType<Map<String, dynamic>>()
                        .toList();
                  }

                  // Remove the aj_subtitle_entries key and add subtitle_entries
                  // Keep as raw JSON maps for fromJson to parse
                  sectionMap.remove('aj_subtitle_entries');
                  sectionMap['subtitle_entries'] = subtitleEntriesJson;

                  // Debug: Log the structure before parsing
                  if (subtitleEntriesJson != null &&
                      subtitleEntriesJson.isNotEmpty) {
                    final firstEntry = subtitleEntriesJson.first;
                    final vocabItems = firstEntry['vocabulary_items'];
                    Fimber.d(
                        'First subtitle entry vocab_items type: ${vocabItems?.runtimeType}');
                    if (vocabItems is List && vocabItems.isNotEmpty) {
                      Fimber.d(
                          'First vocab item type: ${vocabItems.first.runtimeType}');
                    }
                  }

                  final section = AjSectionModel.fromJson(sectionMap);
                  Fimber.d(
                      'Successfully parsed section: ${section.title} (id: ${section.id}, audio: ${section.audioUrl})');
                  return section;
                } catch (e, stackTrace) {
                  Fimber.w('Error parsing section: $e', stacktrace: stackTrace);
                  return null;
                }
              })
              .whereType<AjSectionModel>()
              .toList()
          : <AjSectionModel>[];

      // Sort sections by order_index
      sections.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

      // Parse vocabulary words
      final vocabWordsData = episodeJson['aj_vocabulary_words'] as List?;
      final List<AjVocabularyWordModel> vocabWords = vocabWordsData != null
          ? vocabWordsData
              .map<AjVocabularyWordModel?>((vwJson) {
                try {
                  return AjVocabularyWordModel.fromJson(
                      vwJson as Map<String, dynamic>);
                } catch (e) {
                  Fimber.w('Error parsing vocabulary word: $e');
                  return null;
                }
              })
              .whereType<AjVocabularyWordModel>()
              .toList()
          : <AjVocabularyWordModel>[];

      // Sort vocabulary words by order_index
      vocabWords.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

      // Parse quiz items
      final quizData = episodeJson['aj_quiz_items'] as Map<String, dynamic>?;
      final quizItems =
          quizData != null ? AjQuizItemsModel.fromJson(quizData) : null;

      final episodeDetail = AjEpisodeDetailModel(
        episode: episode,
        sections: sections,
        vocabularyWords: vocabWords,
        quizItems: quizItems,
      );

      Fimber.d(
          'Fetched episode details: ${episode.title} with ${sections.length} sections');
      return Right(episodeDetail);
    } on SocketException catch (e, stackTrace) {
      Fimber.e('Network error fetching episode details: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on HttpException catch (e, stackTrace) {
      Fimber.e('HTTP error fetching episode details: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error fetching episode details: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load episode details: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching episode details: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError = NetworkErrorDetector.isNetworkException(e) ||
          NetworkErrorDetector.isNetworkError(e.toString());
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure.failedToLoadData);
    }
  }

  @override
  Result<List<SubtitleEntryDto>> getSubtitlesBySectionId(
      String sectionId) async {
    try {
      // Fetch subtitle entries with their vocabulary items for a section
      final response = await _supabase.from('aj_subtitle_entries').select('''
            *,
            aj_vocabulary_items(*)
          ''').eq('section_id', sectionId).order('start_time', ascending: true);

      if ((response as List).isEmpty) {
        Fimber.d('No subtitle entries found for section_id: $sectionId');
        return const Right([]);
      }

      final List<SubtitleEntryDto> subtitleEntries = [];

      for (final item in response as List) {
        try {
          // Parse vocabulary items - can be List, Map, or null
          List<VocabularyItemDto>? vocabItemsDto;
          final vocabItemsData = item['aj_vocabulary_items'];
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

          // Convert AJ subtitle entry format to SubtitleEntryDto format
          // AJ uses: start_time, end_time, english_line
          // SubtitleEntryDto expects: start_time, end_time, english_line, order_index
          final itemMap = item as Map<String, dynamic>;

          // Create a SubtitleEntryDto compatible structure
          // Note: We'll use a dummy education_item_id since SubtitleEntryDto requires it
          // But we'll use section_id as the identifier
          subtitleEntries.add(SubtitleEntryDto(
            id: itemMap['id'] as String,
            educationItemId: sectionId, // Using section_id as identifier
            startTime: itemMap['start_time'] as String,
            endTime: itemMap['end_time'] as String,
            englishLine: itemMap['english_line'] as String,
            arabicTranslation: itemMap['arabic_translation'] as String?,
            grammarNote: itemMap['grammar_note'] as String?,
            culturalNote: itemMap['cultural_note'] as String?,
            orderIndex: subtitleEntries.length, // Use index as order
            vocabularyItems: vocabItemsDto,
          ));
        } catch (e, stackTrace) {
          Fimber.e('Error parsing subtitle entry: $e',
              ex: e, stacktrace: stackTrace);
          // Continue with next entry instead of failing completely
        }
      }

      Fimber.d(
          'Fetched ${subtitleEntries.length} subtitle entries for section: $sectionId');
      return Right(subtitleEntries);
    } on SocketException catch (e, stackTrace) {
      Fimber.e('Network error loading section subtitles: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on HttpException catch (e, stackTrace) {
      Fimber.e('HTTP error loading section subtitles: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error loading section subtitles: $e',
          ex: e, stacktrace: stackTrace);
      // Use NetworkErrorDetector for clean network error detection
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load subtitles: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading section subtitles from Supabase: $e',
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
