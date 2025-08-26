import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/localization/localization.dart';

class NetworkFailure extends Failure with EquatableMixin {
  final int? statusCode;
  final DioExceptionType? type;
  final dynamic data;

  const NetworkFailure({
    required String message,
    this.statusCode,
    this.type,
    this.data,
  }) : super(message);

  factory NetworkFailure.fromDioError(DioException error) {
    String message;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        message = Localization.keys.anErrorOccurredPleaseTryAgainLater;
        break;
      case DioExceptionType.sendTimeout:
        message = Localization.keys.anErrorOccurredPleaseTryAgainLater;
        break;
      case DioExceptionType.receiveTimeout:
        message = Localization.keys.anErrorOccurredPleaseTryAgainLater;
        break;
      case DioExceptionType.badResponse:
        message = _handleErrorResponse(error.response);
        break;
      case DioExceptionType.cancel:
        message = Localization.keys.anErrorOccurred;
        break;
      case DioExceptionType.connectionError:
        message = Localization.keys.internetConnectionError;
        break;
      case DioExceptionType.unknown:
        message = Localization.keys.unknownError;
        break;
      default:
        message = Localization.keys.anErrorOccurred;
    }

    return NetworkFailure(
      message: message,
      statusCode: error.response?.statusCode,
      data: error.response?.data,
      type: error.type,
    );
  }

  static String _handleErrorResponse(Response? response) {
    if (response?.data is Map) {
      final data = response?.data as Map;

      if (data.containsKey('message')) {
        return data['message'] as String;
      }

      if (data.containsKey('error')) {
        final error = data['error'];
        if (error is Map && error.containsKey('message')) {
          return error['message'] as String;
        }
        return error.toString();
      }
    }

    // Handle rate limiting
    if (response?.statusCode == 429) {
      return Localization.keys.limitedConnectionError;
    }

    return Localization.keys.anErrorOccurred;
  }

  @override
  List<Object?> get props => [message, statusCode, type, data];

  @override
  String toString() {
    final statusInfo = statusCode != null ? ' (Status: $statusCode)' : '';
    return 'NetworkFailure: $message$statusInfo';
  }
}
