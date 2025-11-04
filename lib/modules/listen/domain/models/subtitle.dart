import 'package:flutter/foundation.dart';
import 'vocabulary.dart';

@immutable
class Subtitle {
  final Duration start;
  final Duration end;
  final String text;
  final String? arabicTranslation;
  final String? grammarNote;
  final List<Vocabulary>? vocabulary;

  const Subtitle({
    required this.start,
    required this.end,
    required this.text,
    this.arabicTranslation,
    this.grammarNote,
    this.vocabulary,
  });
}
