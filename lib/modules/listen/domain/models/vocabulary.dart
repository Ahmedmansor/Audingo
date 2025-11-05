import 'package:flutter/foundation.dart';

@immutable
class Vocabulary {
  final String word;
  final String arabic;
  final String pronunciation;
  final List<String>? examples;

  const Vocabulary({
    required this.word,
    required this.arabic,
    required this.pronunciation,
    this.examples,
  });

  factory Vocabulary.fromJson(Map<String, dynamic> json) {
    return Vocabulary(
      word: json['word'] as String,
      arabic: json['arabic'] as String,
      pronunciation: json['pronunciation'] as String? ?? '',
      examples: json['examples'] != null
          ? (json['examples'] is List
              ? (json['examples'] as List<dynamic>)
                  .map((e) => e.toString())
                  .toList()
              : [json['examples'].toString()])
          : null,
    );
  }
}
