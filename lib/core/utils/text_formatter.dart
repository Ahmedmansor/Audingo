import 'package:injectable/injectable.dart';
import 'package:audingo/core/utils/text_formatter_interface.dart';

/// Implementation of [TextFormatterInterface] for text formatting operations.
@Singleton(as: TextFormatterInterface)
class TextFormatter implements TextFormatterInterface {
  /// Formats text by trimming whitespace and capitalizing the first letter.
  /// Returns an empty string if the input is null or empty.
  ///
  /// Example:
  /// ```dart
  /// TextFormatter.format("  hello world  ") // returns "Hello world"
  /// TextFormatter.format("CAIRO") // returns "Cairo"
  /// TextFormatter.format(null) // returns ""
  /// ```
  @override
  String capitalized(String? text) {
    if (text == null || text.isEmpty) return '';

    // Trim the text
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) return '';

    // Capitalize first letter and keep the rest as is
    return trimmedText[0].toUpperCase() + trimmedText.substring(1);
  }

  /// Capitalizes each word in a string.
  /// Returns an empty string if the input is null or empty.
  ///
  /// Example:
  /// ```dart
  /// TextFormatter.capitalizeEachWord("web development") // returns "Web Development"
  /// TextFormatter.capitalizeEachWord("UI/UX design") // returns "UI/UX Design"
  /// TextFormatter.capitalizeEachWord(null) // returns ""
  /// ```
  @override
  String capitalizeEachWord(String? text) {
    if (text == null || text.isEmpty) return '';

    final trimmedText = text.trim();
    if (trimmedText.isEmpty) return '';

    return trimmedText.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }
}
