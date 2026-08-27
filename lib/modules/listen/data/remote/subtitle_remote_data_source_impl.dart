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
      // Fetch subtitle entries with their vocabulary words
      final response = await _supabase
          .from('subtitle_entries')
          .select('''
            *,
            subtitle_words(
              words(id, word, part_of_speech, pronunciation, difficulty, audio_url, translations)
            )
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
          if (item is Map<String, dynamic>) {
            subtitleEntries.add(SubtitleEntryDto.fromJson(item));
          }
        } catch (e, stackTrace) {
          Fimber.e('Error parsing subtitle entry: $e',
              ex: e, stacktrace: stackTrace);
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
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load subtitles: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error loading subtitles from Supabase: $e',
          ex: e, stacktrace: stackTrace);
      final isNetworkError = NetworkErrorDetector.isNetworkException(e) ||
          NetworkErrorDetector.isNetworkError(e.toString());
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure.failedToLoadData);
    }
  }
}

