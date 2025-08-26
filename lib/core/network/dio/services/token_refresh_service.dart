import 'package:dio/dio.dart';
import 'package:fimber/fimber.dart';
import 'package:audingo/core/network/config/network_config_interface.dart';
import 'package:audingo/core/network/dio/exceptions/network_exception.dart';
import 'package:audingo/localization/localization.dart';

class TokenRefreshService {
  final Dio _dio;
  final String _refreshToken;
  final String _supabaseUrl;
  final String _supabaseAnonKey;

  TokenRefreshService({
    required String refreshToken,
    required NetworkConfigInterface networkConfig,
    Dio? dio,
  })  : _refreshToken = refreshToken,
        _supabaseUrl = networkConfig.supabaseUrl,
        _supabaseAnonKey = networkConfig.supabaseAnonKey,
        _dio = dio ?? Dio() {
    _dio.options.headers['apikey'] = _supabaseAnonKey;
  }

  Future<String> refreshToken() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$_supabaseUrl/auth/v1/token',
        data: {
          'grant_type': 'refresh_token',
          'refresh_token': _refreshToken,
        },
        options: Options(
          validateStatus: (status) => status != null && status < 500,
        ),
      );

      // Handle specific error cases
      if (response.statusCode == 401) {
        Fimber.w('Invalid refresh token');
        throw NetworkFailure(
          message: Localization.keys.userNotLoggedInError,
          statusCode: 401,
        );
      }

      if (response.statusCode != 200) {
        Fimber.e('Token refresh failed with status ${response.statusCode}');
        throw NetworkFailure(
          message: Localization.keys.anErrorOccurred,
          statusCode: response.statusCode,
        );
      }

      if (response.data == null) {
        Fimber.e('Token refresh response data is null');
        throw NetworkFailure(
          message: Localization.keys.anErrorOccurred,
          statusCode: response.statusCode,
        );
      }

      final accessToken = response.data!['access_token'] as String?;
      if (accessToken == null || !accessToken.contains('.')) {
        Fimber.e('Invalid access token format');
        throw NetworkFailure(
          message: Localization.keys.anErrorOccurred,
          statusCode: response.statusCode,
        );
      }

      return accessToken;
    } on DioException catch (e) {
      Fimber.e('DioException during token refresh', ex: e);

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkFailure(
          message: Localization.keys.anErrorOccurredPleaseTryAgainLater,
          statusCode: e.response?.statusCode,
        );
      }

      if (e.type == DioExceptionType.connectionError) {
        throw NetworkFailure(
          message: Localization.keys.internetConnectionError,
          statusCode: e.response?.statusCode,
        );
      }

      throw NetworkFailure.fromDioError(e);
    } catch (e) {
      Fimber.e('Unexpected error during token refresh', ex: e);
      if (e is NetworkFailure) {
        rethrow;
      }
      throw NetworkFailure(
        message: Localization.keys.anErrorOccurred,
        statusCode: 500,
      );
    }
  }
}
