import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/audingo_animate_icon.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/word_translation_check_box.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_size_text/auto_size_text.dart';

class WordTranslationListItem extends StatefulWidget {
  const WordTranslationListItem({
    super.key,
    required this.words,
    required this.index,
  });

  final List<Map> words;
  final int index;

  static const List<double> _speechRates = [0.4, 0.5, 0.6, 0.7];

  @override
  State<WordTranslationListItem> createState() =>
      _WordTranslationListItemState();
}

class _WordTranslationListItemState extends State<WordTranslationListItem> {
  int _tapCount = 0;
  bool _isLongPress = false;

  /// Capitalizes the first letter of a word
  String _capitalizeFirstLetter(String word) {
    if (word.isEmpty) return word;
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  }

  void _handleTap() {
    setState(() {
      _tapCount = (_tapCount + 1) % WordTranslationListItem._speechRates.length;
      _isLongPress = false;
    });
  }

  void _handleLongPress() {
    setState(() {
      _isLongPress = true;
    });
  }

  void _showExampleBottomSheet(BuildContext context) {
    final settingsCubit = SettingsCubit.get(context);
    final example =
        widget.words[widget.index]['Example'] ?? 'No example provided.';
    final englishWordRaw = widget.words[widget.index]['english'] ?? 'Word';
    final englishWord = _capitalizeFirstLetter(englishWordRaw);

    // Determine text direction: if example contains Arabic, use RTL, otherwise LTR
    final bool hasArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(example);
    final TextDirection exampleDirection =
        hasArabic ? TextDirection.rtl : TextDirection.ltr;
    final TextAlign exampleAlign = hasArabic ? TextAlign.right : TextAlign.left;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkGrey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      builder: (context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Title - LTR
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    englishWord,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              // Description with proper text direction
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Directionality(
                  textDirection: exampleDirection,
                  child: Align(
                    alignment: exampleDirection == TextDirection.rtl
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Text(
                      example,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.white.withOpacity(0.7),
                            height: 1.5,
                          ),
                      textAlign: exampleAlign,
                    ),
                  ),
                ),
              ),
              // Listen button with AudingoLogoAnimation
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Speak the example using TTS
                          settingsCubit.speak(example);
                        },
                        icon: AudingoLogoAnimation(
                          word: example,
                          speechRate: WordTranslationListItem._speechRates[0],
                          isLongPress: false,
                          onTap: () {
                            settingsCubit.setSpeed(
                                WordTranslationListItem._speechRates[0]);
                            settingsCubit.speak(example);
                          },
                          onLongPress: () {
                            settingsCubit.setSpeed(0.1);
                            settingsCubit.speak(example);
                          },
                        ),
                        label: Text(
                          Localization.keys.listen,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var singleEducationNavigateToCubit = QuizCubit.get(context);
    var settingsCubit = SettingsCubit.get(context);

    final arabicText = widget.words[widget.index]['Arabic'] ?? '';

    return SizedBox(
      height: 50, // Fixed height for consistent spacing
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          textDirection: TextDirection.ltr,
          children: [
            // English text - LTR direction
            Expanded(
              flex: 3,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: GestureDetector(
                  onTap: () => _showExampleBottomSheet(context),
                  child: AutoSizeText(
                    _capitalizeFirstLetter(
                        widget.words[widget.index]['english'] ?? ''),
                    style: context.textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.left,
                    maxLines: 1,
                    minFontSize: 10,
                  ),
                ),
              ),
            ),

            // Spacing between English and Arabic
            Gaps.dp8,

            // Arabic text - RTL direction
            Expanded(
              flex: 3,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: AutoSizeText(
                  arabicText,
                  style: context.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  minFontSize: 10,
                ),
              ),
            ),

            // Checkbox and icon - fixed width, positioned on the right
            Row(
              textDirection: TextDirection.ltr,
              children: [
                BlocBuilder<QuizCubit, QuizState>(
                  builder: (context, state) {
                    // Simple boolean check instead of complex state.when()
                    bool isSelected = state.selectedQuestions
                        .contains(widget.words[widget.index]['Arabic']);

                    return WordTranslationCheckBox(
                      value: isSelected,
                      onChanged: (newValue) {
                        singleEducationNavigateToCubit.updateValue(
                            newValue!, widget.words[widget.index]['Arabic']);
                      },
                    );
                  },
                ),
                AudingoLogoAnimation(
                  word: widget.words[widget.index]['english'],
                  speechRate: WordTranslationListItem._speechRates[_tapCount],
                  isLongPress: _isLongPress,
                  onTap: () {
                    _handleTap();
                    settingsCubit.setSpeed(
                        WordTranslationListItem._speechRates[_tapCount]);
                    settingsCubit.speak(widget.words[widget.index]['english']);
                  },
                  onLongPress: () {
                    _handleLongPress();
                    settingsCubit.setSpeed(0.1);
                    settingsCubit.speak(widget.words[widget.index]['english']);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
