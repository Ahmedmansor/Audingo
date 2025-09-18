import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/audingo_animate_icon.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/word_translation_check_box.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_awesome_bottom_sheet/flutter_awesome_bottom_sheet.dart';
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

  @override
  Widget build(BuildContext context) {
    var singleEducationNavigateToCubit = QuizCubit.get(context);
    var settingsCubit = SettingsCubit.get(context);
    final AwesomeBottomSheet awesomeBottomSheet = AwesomeBottomSheet();

    return SizedBox(
      height: 50, // Fixed height for consistent spacing
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // English text - takes available space and shrinks if needed
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () {
                awesomeBottomSheet.show(
                  context: context,
                  title: Text(
                      widget.words[widget.index]['english'] ?? 'Default Title'),
                  description: Text(widget.words[widget.index]['Example'] ??
                      'No example provided.'),
                  color: CustomSheetColor(
                    mainColor: Colors.black,
                    accentColor: AppColors.primary,
                    iconColor: Colors.white,
                  ),
                  iconSize: 50,
                  icon: Icons.apps_rounded,
                  radiusTopRight: 30,
                  positive: AwesomeSheetAction(
                    onPressed: () {
                      // BlocProvider.of<SettingsCubit>(context).setSpeed(0.5);
                      // BlocProvider.of<SettingsCubit>(context)
                      //     .speak(words[index]['Example']);
                    },
                    title: 'Listen',
                    icon: Icons.record_voice_over_outlined,
                  ),
                );
              },
              child: AutoSizeText(
                widget.words[widget.index]['english'],
                style: context.textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.start,
                maxLines: 1,
                minFontSize: 10,
              ),
            ),
          ),

          // Spacing between English and Arabic
          Gaps.dp8,

          Expanded(
            flex: 3,
            child: AutoSizeText(
              widget.words[widget.index]['Arabic'],
              style: context.textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              textAlign: TextAlign.right,
              maxLines: 1,
              minFontSize: 10,
            ),
          ),

          // Checkbox and icon - fixed width, positioned on the right
          Row(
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
    );
  }
}
