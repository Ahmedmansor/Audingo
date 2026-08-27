import 'dart:io';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/core/utils/network_error_detector.dart';
import 'package:audingo/modules/quiz/data/models/quiz_word_dto.dart';
import 'package:audingo/modules/quiz/data/remote/quiz_remote_data_source.dart';

@Injectable(as: QuizRemoteDataSource)
class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  final SupabaseClient _supabase;

  QuizRemoteDataSourceImpl(this._supabase);

  @override
  Result<List<QuizWordDto>> getEpisodeQuizWords(String episodeId) async {
    try {
      Fimber.d('Calling get_episode_quiz_words RPC for episode: $episodeId');

      final response = await _supabase.rpc(
        'get_episode_quiz_words',
        params: {'p_education_item_id': episodeId},
      );

      if (response == null || (response is List && response.isEmpty)) {
        Fimber.d('No quiz words returned for episode: $episodeId');
        return const Right([]);
      }

      final List<QuizWordDto> quizWords = [];

      for (final item in response as List) {
        try {
          if (item is Map<String, dynamic>) {
            quizWords.add(QuizWordDto.fromJson(item));
          } else if (item is Map) {
            quizWords.add(QuizWordDto.fromJson(Map<String, dynamic>.from(item)));
          }
        } catch (e, stackTrace) {
          Fimber.w('Error parsing quiz word item: $e', stacktrace: stackTrace);
        }
      }

      Fimber.d('Fetched ${quizWords.length} quiz words for episode: $episodeId');
      return Right(quizWords);
    } on SocketException catch (e, stackTrace) {
      Fimber.e('Network error fetching quiz words: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on HttpException catch (e, stackTrace) {
      Fimber.e('HTTP error fetching quiz words: $e',
          ex: e, stacktrace: stackTrace);
      return Left(Failure.noInternetConnection);
    } on PostgrestException catch (e, stackTrace) {
      Fimber.e('Database error fetching quiz words: $e',
          stacktrace: stackTrace);
      final isNetworkError =
          NetworkErrorDetector.isNetworkPostgrestError(e.message);
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure('Failed to load quiz words: ${e.message}'));
    } catch (e, stackTrace) {
      Fimber.e('Unexpected error fetching quiz words: $e',
          ex: e, stacktrace: stackTrace);
      final isNetworkError = NetworkErrorDetector.isNetworkException(e) ||
          NetworkErrorDetector.isNetworkError(e.toString());
      return Left(isNetworkError
          ? Failure.noInternetConnection
          : Failure.failedToLoadData);
    }
  }
}
