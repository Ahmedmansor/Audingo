import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:audingo/core/utils/network_error_detector.dart';
import 'package:audingo/modules/listen/data/failure/listen_failure.dart';

class Cache {
  /// Generate a unique filename from URL using hash
  /// This ensures different URLs don't collide even if they have the same filename
  String _getCacheFileName(String url) {
    // Use hash of the full URL (including query parameters) to ensure uniqueness
    final bytes = utf8.encode(url);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Load file from cache or download it
  /// Returns the file if successful, null otherwise
  /// Throws NoInternetConnection if there's no internet connection
  Future<File?> load(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final fileName = _getCacheFileName(url);
    final filePath = '${directory.path}/$fileName';
    final file = File(filePath);

    if (await file.exists()) {
      return file;
    } else {
      try {
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          await file.writeAsBytes(response.bodyBytes);
          return file;
        }
      } on SocketException {
        // No internet connection
        throw const ListenFailure.noInternetConnection();
      } on HttpException {
        // HTTP error (could be network related)
        throw const ListenFailure.noInternetConnection();
      } catch (e) {
        // Use NetworkErrorDetector for clean network error detection
        if (NetworkErrorDetector.isNetworkException(e) ||
            NetworkErrorDetector.isNetworkError(e.toString())) {
          throw const ListenFailure.noInternetConnection();
        }
        // Re-throw other errors as failed to download
        throw const ListenFailure.failedToDownloadAudio();
      }
    }
    return null;
  }

  /// Check if file is cached
  Future<bool> isCached(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final fileName = _getCacheFileName(url);
    final filePath = '${directory.path}/$fileName';
    final file = File(filePath);
    return await file.exists();
  }
}
