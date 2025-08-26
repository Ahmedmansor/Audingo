import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fimber/fimber.dart';
import 'package:audingo/core/network/config/network_config_interface.dart';
import 'package:audingo/core/network/dio/exceptions/network_exception.dart';
import 'package:audingo/core/network/dio/services/token_refresh_service.dart';
import 'package:audingo/localization/localization.dart';

class AuthInterceptor extends Interceptor {
  final String supabaseAnonKey;
  final NetworkConfigInterface _config;
  final Dio _dio;
  String? _accessToken;
  String? _refreshToken;
  bool _isRefreshing = false;
  final List<Completer<String>> _pendingRequests = [];

  AuthInterceptor({
    required this.supabaseAnonKey,
    required NetworkConfigInterface config,
    Dio? dio,
  })  : _config = config,
        _dio = dio ?? Dio();

  void setTokens({String? accessToken, String? refreshToken}) {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add Supabase anon key to all requests
    options.headers['apikey'] = supabaseAnonKey;
    options.headers['Content-Type'] = options.contentType;

    // Add authorization header if we have an access token
    if (_accessToken != null) {
      options.headers['Authorization'] = 'Bearer $_accessToken';
    } else {
      // If no access token, use anon key as bearer token for Supabase Functions
      options.headers['Authorization'] = 'Bearer $supabaseAnonKey';
    }

    // Log request headers for debugging
    Fimber.d('Request headers: ${options.headers}');

    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    // Log error details
    Fimber.e(
      'Request error: ${err.response?.statusCode}, ${err.response?.statusMessage}',
      ex: err,
    );
    Fimber.e('Error response headers: ${err.response?.headers}');
    Fimber.e('Error response data: ${err.response?.data}');

    if (err.response?.statusCode == 401 && _refreshToken != null) {
      if (_isRefreshing) {
        try {
          final newToken = await _waitForTokenRefresh();
          return handler
              .resolve(await _retryRequest(err.requestOptions, newToken));
        } catch (e) {
          Fimber.e('Error while waiting for token refresh', ex: e);
          return _handleRefreshError(e, err, handler);
        }
      }

      _isRefreshing = true;

      try {
        final refreshService = TokenRefreshService(
          refreshToken: _refreshToken!,
          dio: _dio,
          networkConfig: _config,
        );

        final newToken = await refreshService.refreshToken();
        _accessToken = newToken;

        // Resolve all pending requests
        for (final completer in _pendingRequests) {
          completer.complete(newToken);
        }
        _pendingRequests.clear();

        // Retry the original request with new token
        return handler
            .resolve(await _retryRequest(err.requestOptions, newToken));
      } catch (e) {
        Fimber.e('Token refresh failed', ex: e);
        return _handleRefreshError(e, err, handler);
      } finally {
        _isRefreshing = false;
      }
    }

    super.onError(err, handler);
  }

  Future<void> _handleRefreshError(
    Object error,
    DioException originalError,
    ErrorInterceptorHandler handler,
  ) async {
    // Clear tokens on refresh failure
    _accessToken = null;
    _refreshToken = null;

    // Reject all pending requests
    for (final completer in _pendingRequests) {
      completer.completeError(error);
    }
    _pendingRequests.clear();

    // Handle network failures
    if (error is NetworkFailure) {
      return handler.reject(DioException(
        requestOptions: originalError.requestOptions,
        error: error,
      ));
    }

    // For any other error, return a generic error
    return handler.reject(DioException(
      requestOptions: originalError.requestOptions,
      error: NetworkFailure(
        message: Localization.keys.anErrorOccurred,
        statusCode: 500,
      ),
    ));
  }

  Future<String> _waitForTokenRefresh() async {
    final completer = Completer<String>();
    _pendingRequests.add(completer);
    return completer.future;
  }

  Future<Response<dynamic>> _retryRequest(
    RequestOptions requestOptions,
    String newToken,
  ) async {
    final options = Options(
      method: requestOptions.method,
      headers: {
        ...requestOptions.headers,
        'Authorization': 'Bearer $newToken',
      },
      contentType: requestOptions.contentType,
      responseType: requestOptions.responseType,
      validateStatus: requestOptions.validateStatus,
      receiveDataWhenStatusError: requestOptions.receiveDataWhenStatusError,
      extra: requestOptions.extra,
    );

    return _dio.request<dynamic>(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
      cancelToken: requestOptions.cancelToken,
    );
  }
}
