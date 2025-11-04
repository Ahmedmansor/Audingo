import 'package:flutter/foundation.dart';

@immutable
class Subtitle {
  final Duration start;
  final Duration end;
  final String text;
  final String? arabicTranslation;
  final String? grammarNote;

  const Subtitle({
    required this.start,
    required this.end,
    required this.text,
    this.arabicTranslation,
    this.grammarNote,
  });
}
