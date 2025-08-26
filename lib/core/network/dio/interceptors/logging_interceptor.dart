import 'dart:developer' as developer;

import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  final bool logRequestBody;
  final bool logResponseBody;
  final bool logError;

  LoggingInterceptor({
    this.logRequestBody = true,
    this.logResponseBody = true,
    this.logError = true,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestPath = '${options.baseUrl}${options.path}';
    developer.log(
      'REQUEST[${options.method}] => PATH: $requestPath',
      name: 'Dio',
    );

    if (logRequestBody && options.data != null) {
      developer.log(
        'REQUEST BODY: ${options.data}',
        name: 'Dio',
      );
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    developer.log(
      'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
      name: 'Dio',
    );

    if (logResponseBody) {
      developer.log(
        'RESPONSE BODY: ${response.data}',
        name: 'Dio',
      );
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (logError) {
      developer.log(
        'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
        name: 'Dio',
        error: err,
        stackTrace: err.stackTrace,
      );

      if (err.response?.data != null) {
        developer.log(
          'ERROR BODY: ${err.response?.data}',
          name: 'Dio',
        );
      }
    }

    super.onError(err, handler);
  }
}
