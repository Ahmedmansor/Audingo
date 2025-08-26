import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fimber/fimber.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/core/network/config/network_config_interface.dart';
import 'package:audingo/core/network/dio/exceptions/network_exception.dart';
import 'package:audingo/core/network/dio/interceptors/auth_interceptor.dart';
import 'package:audingo/core/network/dio/interceptors/logging_interceptor.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';

@injectable
class SupabaseDioClient {
  final Dio _dio;

  final NetworkConfigInterface _configInterface;
  late final AuthInterceptor _authInterceptor;

  SupabaseDioClient(this._configInterface) : _dio = Dio() {
    // Add auth interceptor
    _authInterceptor = AuthInterceptor(
      supabaseAnonKey: _configInterface.supabaseAnonKey,
      config: _configInterface,
      dio: _dio,
    );
    _dio.interceptors.add(_authInterceptor);

    // Add logging interceptor if enabled
    if (_configInterface.enableLogging) {
      _dio.interceptors.add(LoggingInterceptor());
    }

    // Configure timeouts
    _dio.options.connectTimeout =
        Duration(milliseconds: _configInterface.connectTimeout);
    _dio.options.receiveTimeout =
        Duration(milliseconds: _configInterface.receiveTimeout);

    // Add error handling
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          Fimber.e('Network request failed', ex: error);
          handler.next(error);
        },
      ),
    );
  }

  // Set both access token and refresh token
  void setTokens({String? accessToken, String? refreshToken}) {
    _authInterceptor.setTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  // Clear all tokens
  void clearTokens() {
    _authInterceptor.setTokens(accessToken: null, refreshToken: null);
  }

  /// Uploads a file to Supabase Storage with optional metadata
  ///
  /// [path] - The storage bucket path (e.g., 'certificates')
  /// [file] - The file to upload
  /// [metadata] - Optional metadata to attach to the file
  ///
  /// Returns Result with either NetworkFailure or the response data
  Result<T> uploadFile<T extends Object>({
    required String path,
    File? file,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final formData = FormData.fromMap({
        if (metadata != null) ...metadata,
        if (file != null)
          'file': await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
      });

      final response = await _dio.post<T>(
        '${_configInterface.supabaseUrl}/functions/v1/$path',
        data: formData,
        options:
            file != null ? Options(contentType: 'multipart/form-data') : null,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(response.data as T);
      }

      Fimber.e('Upload failed with status code: ${response.statusCode}');
      return Left(NetworkFailure(
        message: 'Upload failed with status code: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      Fimber.e('Failed to upload file to $path', ex: e);
      return Left(NetworkFailure.fromDioError(e));
    } catch (e) {
      Fimber.e('Unexpected error while uploading file to $path', ex: e);
      return Left(NetworkFailure(message: 'Failed to upload file: $e'));
    }
  }

  /// Updates a file in Supabase Storage with optional metadata
  ///
  /// [path] - The storage bucket path (e.g., 'certificates')
  /// [file] - The file to update
  /// [metadata] - Optional metadata to attach to the file
  ///
  /// Returns Result with either NetworkFailure or the response data
  Result<T> updateFile<T extends Object>({
    required String path,
    File? file,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await _dio.put<T>(
        '${_configInterface.supabaseUrl}/functions/v1/$path',
        data: {
          if (metadata != null) ...metadata,
          if (file != null)
            'file': await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
        },
        options:
            file != null ? Options(contentType: 'multipart/form-data') : null,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(response.data as T);
      }

      Fimber.e('Update failed with status code: ${response.statusCode}');
      return Left(NetworkFailure(
        message: 'Update failed with status code: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      Fimber.e('Failed to update file at $path', ex: e);
      return Left(NetworkFailure.fromDioError(e));
    } catch (e) {
      Fimber.e('Unexpected error while updating file at $path', ex: e);
      return Left(NetworkFailure(message: 'Failed to update file: $e'));
    }
  }

  /// Makes a GET request to the specified endpoint
  ///
  /// Returns Result with either NetworkFailure or the response data
  Result<T> get<T extends Object>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<T>(
        '${_configInterface.supabaseUrl}/functions/v1/$path',
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200) {
        return Right(response.data as T);
      }

      Fimber.e('GET request failed with status code: ${response.statusCode}');
      return Left(NetworkFailure(
        message: 'GET request failed with status code: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      Fimber.e('Failed to make GET request to $path', ex: e);
      return Left(NetworkFailure.fromDioError(e));
    } catch (e) {
      Fimber.e('Unexpected error during GET request to $path', ex: e);
      return Left(NetworkFailure(message: 'GET request failed: $e'));
    }
  }

  /// Makes a PUT request to the specified endpoint
  ///
  /// Returns Result with either NetworkFailure or the response data
  Result<T> put<T extends Object>(
    String path, {
    Map<String, dynamic>? queryParameters,
    dynamic data,
  }) async {
    try {
      final response = await _dio.put<T>(
        '${_configInterface.supabaseUrl}/functions/v1/$path',
        queryParameters: queryParameters,
        data: data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(response.data as T);
      }

      Fimber.e('PUT request failed with status code: ${response.statusCode}');
      return Left(NetworkFailure(
        message: 'PUT request failed with status code: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      Fimber.e('Failed to make PUT request to $path', ex: e);
      return Left(NetworkFailure.fromDioError(e));
    } catch (e) {
      Fimber.e('Unexpected error during PUT request to $path', ex: e);
      return Left(NetworkFailure(message: 'PUT request failed: $e'));
    }
  }

  /// Makes a DELETE request to the specified endpoint
  ///
  /// Returns Result with either NetworkFailure or the response data
  Result<T> delete<T extends Object>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.delete<T>(
        '${_configInterface.supabaseUrl}/functions/v1/$path',
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return Right(response.data as T);
      }

      Fimber.e(
          'DELETE request failed with status code: ${response.statusCode}');
      return Left(NetworkFailure(
        message:
            'DELETE request failed with status code: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      Fimber.e('Failed to make DELETE request to $path', ex: e);
      return Left(NetworkFailure.fromDioError(e));
    } catch (e) {
      Fimber.e('Unexpected error during DELETE request to $path', ex: e);
      return Left(NetworkFailure(message: 'DELETE request failed: $e'));
    }
  }

  // Get the underlying Dio instance if needed
  Dio get dio => _dio;
}
