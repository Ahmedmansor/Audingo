/// Interface for text formatting operations.
abstract class TextFormatterInterface {
  /// Capitalizes the first letter of the text and trims whitespace.
  /// Returns an empty string if the input is null or empty.
  ///
  /// Example:
  /// ```dart
  /// formatter.capitalized("  hello world  ") // returns "Hello world"
  /// formatter.capitalized("CAIRO") // returns "Cairo"
  /// formatter.capitalized(null) // returns ""
  /// ```
  String capitalized(String? text);

  String capitalizeEachWord(String? text);
}
