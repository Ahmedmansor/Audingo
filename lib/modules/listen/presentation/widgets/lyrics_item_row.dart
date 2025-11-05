import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/domain/models/vocabulary.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/modules/listen/presentation/widgets/vocabulary_bubble_widget.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'translation_button.dart';
import 'grammar_button.dart';

class LyricsItemRow extends StatefulWidget {
  final Subtitle subtitle;
  final int index;
  final int currentIndex;
  final double fontSize;
  final ListenCubit cubit;

  const LyricsItemRow({
    super.key,
    required this.subtitle,
    required this.index,
    required this.currentIndex,
    required this.fontSize,
    required this.cubit,
  });

  @override
  State<LyricsItemRow> createState() => _LyricsItemRowState();
}

class _LyricsItemRowState extends State<LyricsItemRow> {
  final Map<String, GlobalKey> _wordKeys = {};
  final Map<String, Vocabulary> _vocabularyMap = {};
  Vocabulary? _selectedVocabulary;

  @override
  void initState() {
    super.initState();
    _initializeVocabulary();
  }

  void _initializeVocabulary() {
    if (widget.subtitle.vocabulary != null) {
      for (final vocab in widget.subtitle.vocabulary!) {
        // Create a normalized key for matching (lowercase, no punctuation)
        final normalizedWord = _normalizeWord(vocab.word);
        _vocabularyMap[normalizedWord] = vocab;
        // Create a unique key for each vocabulary word
        _wordKeys[vocab.word] = GlobalKey();
      }
    }
  }

  String _normalizeWord(String word) {
    // Remove punctuation and convert to lowercase for matching
    return word.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '');
  }

  Vocabulary? _findVocabularyForWord(String word) {
    final normalizedWord = _normalizeWord(word);
    return _vocabularyMap[normalizedWord];
  }

  void _onVocabularyWordTap(Vocabulary vocabulary, GlobalKey key) {
    setState(() {
      _selectedVocabulary = vocabulary;
    });
    // Hide other bubbles first
    VocabularyBubbleWidget.hideAllVocabularyBubbles();
    // Show vocabulary bubble
    _showVocabularyBubble(vocabulary, key);
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.currentIndex == widget.index;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
              onTap: () => widget.cubit.playLine(widget.index),
              child: SvgAsset(
                ImagePaths.icPlay,
                iconSize: 20,
                color: isActive ? AppColors.primary : AppColors.greyForText,
              )),
          Gaps.dp8,
          Expanded(
            child: GestureDetector(
              onTap: () => widget.cubit.jumpToSubtitle(widget.index),
              child: RichText(
                text: TextSpan(
                  children: widget.subtitle.text.split(' ').map((word) {
                    final cleanWord = word.replaceAll(RegExp(r'[^\w\s]'), '');
                    final vocabulary = _findVocabularyForWord(cleanWord);

                    if (vocabulary != null) {
                      // This is a vocabulary word - underline it and make it clickable
                      final key = _wordKeys[vocabulary.word] ?? GlobalKey();
                      _wordKeys[vocabulary.word] = key;

                      return WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GestureDetector(
                          onTap: () {
                            _onVocabularyWordTap(vocabulary, key);
                          },
                          child: Text(
                            '$word ',
                            key: key,
                            style: TextStyle(
                              fontSize: widget.fontSize,
                              fontWeight: FontWeight
                                  .bold, // Always bold for vocabulary words
                              color: isActive
                                  ? Colors.white
                                  : AppColors.primary.withOpacity(0.5),
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primary,
                              decorationThickness: 1.5, // Single underline
                            ),
                          ),
                        ),
                      );
                    } else {
                      // Regular word - no underline
                      return TextSpan(
                        text: '$word ',
                        style: TextStyle(
                          fontSize: widget.fontSize,
                          fontWeight:
                              isActive ? FontWeight.bold : FontWeight.w100,
                          color: isActive
                              ? Colors.white
                              : AppColors.primary.withOpacity(0.5),
                        ),
                      );
                    }
                  }).toList(),
                ),
              ),
            ),
          ),
          //icGrammar icon
          Gaps.dp8,
          TranslationButton(
            subtitle: widget.subtitle,
            cubit: widget.cubit,
          ),
          Gaps.dp8,
          GrammarButton(
            subtitle: widget.subtitle,
            cubit: widget.cubit,
          ),
          // Create vocabulary bubble widget offstage when needed
          // It manages its own overlay
          Offstage(
            child: _selectedVocabulary != null &&
                    _wordKeys.containsKey(_selectedVocabulary!.word)
                ? VocabularyBubbleWidget(
                    vocabulary: _selectedVocabulary!,
                    wordKey: _wordKeys[_selectedVocabulary!.word]!,
                    cubit: widget.cubit,
                    onDismiss: () {
                      // Reset state when bubble is dismissed
                      setState(() {
                        _selectedVocabulary = null;
                      });
                    },
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  void _showVocabularyBubble(Vocabulary vocabulary, GlobalKey key) {
    // VocabularyBubbleWidget manages its own overlay
    // We just need to create it in the widget tree (offstage) so it has context
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _wordKeys.containsKey(vocabulary.word)) {
        setState(() {
          // The widget will be created in build method if needed
        });
      }
    });
  }
}
