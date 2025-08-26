import 'package:audingo/core/error_handler/failure.dart';

/// Network failure that wraps raw network response data
class NetworkFailure extends Failure {
  final int? statusCode;
  final Map<String, dynamic> response;

  const NetworkFailure({
    required this.response,
    this.statusCode,
    String? message,
  }) : super(message ?? 'Network error occurred');

  /// Extract a specific field from the response
  T? getField<T>(String key) {
    return response[key] as T?;
  }

  /// Check if the response contains a specific key
  bool hasField(String key) {
    return response.containsKey(key);
  }

  @override
  String toString() =>
      'NetworkFailure(statusCode: $statusCode, response: $response)';
}
