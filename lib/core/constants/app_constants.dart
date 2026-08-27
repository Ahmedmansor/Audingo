/// Global application constants and media URL resolvers
class AppConstants {
  AppConstants._();

  /// Cloudflare R2 Audio CDN Base URL
  static const String r2AudioBaseUrl =
      'https://pub-63515f106e9a4757a49e9626149ea7f6.r2.dev/';

  /// Resolves an audio/media URL.
  /// If the path is relative (e.g. 'A2/1-...mp3'), prepends [r2AudioBaseUrl].
  /// If the path is already absolute (starts with http/https), returns it directly.
  static String? resolveAudioUrl(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    final trimmed = path.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    final relativePath =
        trimmed.startsWith('/') ? trimmed.substring(1) : trimmed;
    return '$r2AudioBaseUrl$relativePath';
  }
}
