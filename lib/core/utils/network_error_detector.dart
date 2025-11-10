import 'dart:io';

/// Utility class for detecting network-related errors
/// Provides a clean, centralized way to check if an error is network-related
class NetworkErrorDetector {
  /// Network error keywords that indicate a network connectivity issue
  static const List<String> _networkErrorKeywords = [
    'internet',
    'connection',
    'network',
    'socket',
    'failed host lookup',
    'network is unreachable',
    'connection refused',
    'connection timeout',
    'connection error',
    'timeout',
    'no internet',
    'offline',
  ];

  /// Check if an error message indicates a network connectivity issue
  static bool isNetworkError(String? message) {
    if (message == null || message.isEmpty) return false;

    final lowerMessage = message.toLowerCase();
    return _networkErrorKeywords.any(
      (keyword) => lowerMessage.contains(keyword.toLowerCase()),
    );
  }

  /// Check if an exception is a network-related exception type
  static bool isNetworkException(Object error) {
    return error is SocketException ||
        error is HttpException ||
        error.toString().toLowerCase().contains('socket') ||
        error.toString().toLowerCase().contains('connection');
  }

  /// Check if a PostgrestException indicates a network error
  static bool isNetworkPostgrestError(String message) {
    return isNetworkError(message);
  }
}
