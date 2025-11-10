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
  // State management
  final Map<String, GlobalKey> _wordKeys = {};
  final Map<String, Vocabulary> _vocabularyMap = {};
  Vocabulary? _selectedVocabulary;
  GlobalKey? _selectedVocabularyKey;
  bool _keysInitialized = false;

  // Unique instance ID to prevent key conflicts across widget instances
  late final String _instanceId =
      '${widget.index}_${DateTime.now().microsecondsSinceEpoch}';

  // Lifecycle methods

  @override
  void initState() {
    super.initState();
    _initializeVocabulary();
  }

  @override
  void didUpdateWidget(LyricsItemRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.subtitle != widget.subtitle) {
      _resetVocabulary();
      _initializeVocabulary();
    }
  }

  @override
  void dispose() {
    _wordKeys.clear();
    _vocabularyMap.clear();
    super.dispose();
  }

  // Vocabulary initialization
  void _resetVocabulary() {
    _wordKeys.clear();
    _vocabularyMap.clear();
    _keysInitialized = false;
  }

  void _initializeVocabulary() {
    if (_keysInitialized) return;

    final vocabulary = widget.subtitle.vocabulary;
    if (vocabulary == null) {
      _keysInitialized = true;
      return;
    }

    for (final vocab in vocabulary) {
      final normalizedWord = _normalizeWord(vocab.word);
      _vocabularyMap[normalizedWord] = vocab;
    }
    _keysInitialized = true;
  }

  // Word processing helpers
  String _normalizeWord(String word) {
    return word.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '');
  }

  Vocabulary? _findVocabularyForWord(String word) {
    final normalizedWord = _normalizeWord(word);
    return _vocabularyMap[normalizedWord];
  }

  String _getUniqueWordKey(String word) => '${_instanceId}_$word';

  GlobalKey _getOrCreateWordKey(String uniqueKeyId) {
    return _wordKeys.putIfAbsent(
      uniqueKeyId,
      () => GlobalKey(debugLabel: uniqueKeyId),
    );
  }

  // Vocabulary bubble handling
  void _onVocabularyWordTap(Vocabulary vocabulary, GlobalKey key) {
    setState(() {
      _selectedVocabulary = vocabulary;
      _selectedVocabularyKey = key;
    });
    VocabularyBubbleWidget.hideAllVocabularyBubbles();
  }

  void _dismissVocabularyBubble() {
    setState(() {
      _selectedVocabulary = null;
      _selectedVocabularyKey = null;
    });
  }

  // Text span builders
  InlineSpan _buildTextSpan(String word, int wordIndex, bool isActive) {
    final cleanWord = word.replaceAll(RegExp(r'[^\w\s]'), '');
    final vocabulary = _findVocabularyForWord(cleanWord);

    if (vocabulary != null) {
      return _buildVocabularyTextSpan(word, vocabulary, wordIndex, isActive);
    } else {
      return _buildRegularTextSpan(word, isActive);
    }
  }

  WidgetSpan _buildVocabularyTextSpan(
    String word,
    Vocabulary vocabulary,
    int wordIndex,
    bool isActive,
  ) {
    final uniqueKeyId = '${_getUniqueWordKey(vocabulary.word)}_pos$wordIndex';
    final key = _getOrCreateWordKey(uniqueKeyId);

    return WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: GestureDetector(
        onTap: () => _onVocabularyWordTap(vocabulary, key),
        child: Text(
          '$word ',
          key: key,
          style: _getVocabularyTextStyle(isActive),
        ),
      ),
    );
  }

  TextSpan _buildRegularTextSpan(String word, bool isActive) {
    return TextSpan(
      text: '$word ',
      style: _getRegularTextStyle(isActive),
    );
  }

  // Text styles
  TextStyle _getVocabularyTextStyle(bool isActive) {
    return TextStyle(
      fontSize: widget.fontSize,
      fontWeight: FontWeight.bold,
      color: isActive ? Colors.white : AppColors.primary.withOpacity(0.5),
      decoration: TextDecoration.underline,
      decorationColor: AppColors.primary,
      decorationThickness: 1.5,
    );
  }

  TextStyle _getRegularTextStyle(bool isActive) {
    return TextStyle(
      fontSize: widget.fontSize,
      fontWeight: isActive ? FontWeight.bold : FontWeight.w100,
      color: isActive ? Colors.white : AppColors.primary.withOpacity(0.5),
    );
  }

  // Build methods
  @override
  Widget build(BuildContext context) {
    final isActive = widget.currentIndex == widget.index;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPlayButton(isActive),
          Gaps.dp8,
          _buildLyricsText(isActive),
          Gaps.dp8,
          // Use SizedBox to reserve space for icons to prevent layout shift
          SizedBox(
            width: 20,
            height: 20,
            child: TranslationButton(
              subtitle: widget.subtitle,
              cubit: widget.cubit,
            ),
          ),
          Gaps.dp8,
          SizedBox(
            width: 20,
            height: 20,
            child: GrammarButton(
              subtitle: widget.subtitle,
              cubit: widget.cubit,
            ),
          ),
          _buildVocabularyBubble(),
        ],
      ),
    );
  }

  Widget _buildPlayButton(bool isActive) {
    return SizedBox(
      width: 20,
      height: 20,
      child: GestureDetector(
        onTap: () => widget.cubit.playLine(widget.index),
        child: SvgAsset(
          ImagePaths.icPlay,
          iconSize: 20,
          color: isActive ? AppColors.primary : AppColors.greyForText,
        ),
      ),
    );
  }

  Widget _buildLyricsText(bool isActive) {
    return Expanded(
      child: GestureDetector(
        onTap: () => widget.cubit.jumpToSubtitle(widget.index),
        child: RichText(
          text: TextSpan(
            children: widget.subtitle.text
                .split(' ')
                .asMap()
                .entries
                .map((entry) => _buildTextSpan(
                      entry.value,
                      entry.key,
                      isActive,
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildVocabularyBubble() {
    if (_selectedVocabulary == null || _selectedVocabularyKey == null) {
      return const SizedBox.shrink();
    }

    return Offstage(
      child: VocabularyBubbleWidget(
        vocabulary: _selectedVocabulary!,
        wordKey: _selectedVocabularyKey!,
        cubit: widget.cubit,
        onDismiss: _dismissVocabularyBubble,
      ),
    );
  }
}
