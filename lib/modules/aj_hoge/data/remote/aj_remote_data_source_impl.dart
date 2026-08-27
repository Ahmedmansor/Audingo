import 'dart:io';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/core/utils/network_error_detector.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_model.dart';
import 'package:audingo/modules/aj_hoge/data/models/aj_episode_detail_model.dart';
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
      // Fetch episode with sections, subtitles, words, and quiz
      final response = await _supabase.from('aj_episodes').select('''
            *,
            aj_sections(
              *,
              aj_subtitle_entries(
                *,
                aj_subtitle_words(
                  words(id, word, part_of_speech, pronunciation, difficulty, audio_url, translations)
                )
              )
            ),
            aj_quiz_items(questions, answers)
          ''').eq('id', episodeId).single();

      final episodeDetail =
          AjEpisodeDetailModel.fromJson(response as Map<String, dynamic>);

      Fimber.d(
          'Fetched episode details: ${episodeDetail.episode.title} with ${episodeDetail.sections?.length ?? 0} sections');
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
          stacktrace: stackTrace);
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load episode details: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching episode details: $e',
          ex: e, stacktrace: stackTrace);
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
      final response = await _supabase.from('aj_subtitle_entries').select('''
            *,
            aj_subtitle_words(
              words(id, word, part_of_speech, pronunciation, difficulty, audio_url, translations)
            )
          ''').eq('section_id', sectionId).order('order_index', ascending: true);

      if ((response as List).isEmpty) {
        Fimber.d('No subtitle entries found for section_id: $sectionId');
        return const Right([]);
      }

      final List<SubtitleEntryDto> subtitleEntries = [];

      for (final item in response as List) {
        try {
          if (item is Map<String, dynamic>) {
            // Map aj_subtitle_words to subtitle_words for SubtitleEntryDto
            final map = Map<String, dynamic>.from(item);
            if (map.containsKey('aj_subtitle_words')) {
              map['subtitle_words'] = map['aj_subtitle_words'];
            }
            subtitleEntries.add(SubtitleEntryDto.fromJson(map));
          }
        } catch (e, stackTrace) {
          Fimber.e('Error parsing subtitle entry: $e',
              ex: e, stacktrace: stackTrace);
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
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load subtitles: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading section subtitles from Supabase: $e',
          ex: e, stacktrace: stackTrace);
      final isNetworkError = NetworkErrorDetector.isNetworkException(e) ||
          NetworkErrorDetector.isNetworkError(e.toString());
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure.failedToLoadData);
    }
  }
}
