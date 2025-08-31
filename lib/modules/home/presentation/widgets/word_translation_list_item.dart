import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/home/presentation/widgets/word_translation_check_box.dart';
import 'package:audingo/modules/home/presentation/widgets/audingo_animate_icon.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_awesome_bottom_sheet/flutter_awesome_bottom_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_size_text/auto_size_text.dart';

class WordTranslationListItem extends StatelessWidget {
  const WordTranslationListItem({
    super.key,
    required this.words,
    required this.index,
  });

  final List<Map> words;
  final int index;

  @override
  Widget build(BuildContext context) {
    var singleEducationNavigateToCubit = QuizCubit.get(context);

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
                  title: Text(words[index]['english'] ?? 'Default Title'),
                  description:
                      Text(words[index]['Example'] ?? 'No example provided.'),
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
                words[index]['english'],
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
              words[index]['Arabic'],
              style: context.textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              textAlign: TextAlign.right,
              maxLines: 1,
              minFontSize: 10,
            ),
          ),

          // Spacing between text and controls

          // Checkbox and icon - fixed width, positioned on the right
          Row(
            // mainAxisSize: MainAxisSize.min,
            children: [
              BlocBuilder<QuizCubit, QuizState>(
                builder: (context, state) {
                  // Simple boolean check instead of complex state.when()
                  bool isSelected =
                      state.selectedQuestions.contains(words[index]['Arabic']);

                  return WordTranslationCheckBox(
                    value: isSelected,
                    onChanged: (newValue) {
                      singleEducationNavigateToCubit.updateValue(
                          newValue!, words[index]['Arabic']);
                    },
                  );
                },
              ),
              GestureDetector(
                onLongPress: () {
                  // BlocProvider.of<SettingsCubit>(context).setSpeed(0.1);
                  // BlocProvider.of<SettingsCubit>(context)
                  //     .speak(words[index]['english']);
                },
                child: IconButton(
                    onPressed: () {
                      // BlocProvider.of<SettingsCubit>(context).setSpeed(0.5);
                      // BlocProvider.of<SettingsCubit>(context)
                      //     .speak(words[index]['english']);
                    },
                    icon: AudingoLogoAnimation()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
