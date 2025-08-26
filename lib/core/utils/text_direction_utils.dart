import 'package:flutter/material.dart';
import 'package:audingo/localization/localization.dart';

/// Utility class for handling text direction based on app language and text content
class TextDirectionUtils {
  /// Arabic Unicode ranges
  static final List<RegExp> _arabicUnicodeRanges = [
    RegExp(r'[\u0600-\u06FF]'), // Basic Arabic
    RegExp(r'[\u0750-\u077F]'), // Arabic Supplement
    RegExp(r'[\u08A0-\u08FF]'), // Arabic Extended-A
    RegExp(r'[\uFB50-\uFDFF]'), // Arabic Presentation Forms-A
    RegExp(r'[\uFE70-\uFEFF]'), // Arabic Presentation Forms-B
  ];

  /// Determines if text contains Arabic characters
  static bool _containsArabicCharacters(String text) {
    return _arabicUnicodeRanges.any((regex) => regex.hasMatch(text));
  }

  /// Gets the appropriate text direction based on app language and text content
  /// 
  /// Logic:
  /// - If app is in Arabic: Always use RTL
  /// - If app is in English: Check text content
  ///   - If text contains Arabic characters: Use RTL
  ///   - Otherwise: Use LTR
  /// - For other languages: Default to LTR
  static TextDirection getTextDirection(String text) {
    // Get current app language
    final appLanguage = Localization.locale.value.languageCode;
    
    // If app is in Arabic, default to RTL
    if (appLanguage == 'ar') {
      return TextDirection.rtl;
    }
    
    // If app is in English, check if text contains Arabic characters
    if (appLanguage == 'en') {
      // If text contains Arabic characters, use RTL
      if (_containsArabicCharacters(text)) {
        return TextDirection.rtl;
      }
      
      // Otherwise, use LTR for English text
      return TextDirection.ltr;
    }
    
    // Default to LTR for other languages
    return TextDirection.ltr;
  }

  /// Gets text alignment based on text direction
  static TextAlign getTextAlign(TextDirection textDirection) {
    return textDirection == TextDirection.rtl 
        ? TextAlign.right 
        : TextAlign.left;
  }

  /// Gets the appropriate text direction and alignment for a given text
  /// Returns a map with 'direction' and 'align' keys
  static Map<String, dynamic> getTextDirectionAndAlign(String text) {
    final direction = getTextDirection(text);
    final align = getTextAlign(direction);
    
    return {
      'direction': direction,
      'align': align,
    };
  }
} 