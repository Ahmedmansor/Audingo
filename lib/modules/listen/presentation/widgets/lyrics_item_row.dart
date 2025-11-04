import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'translation_button.dart';
import 'grammar_button.dart';

class LyricsItemRow extends StatelessWidget {
  final Subtitle subtitle;
  final int index;
  final int currentIndex;
  final ListenCubit cubit;

  const LyricsItemRow({
    super.key,
    required this.subtitle,
    required this.index,
    required this.currentIndex,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = currentIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
              onTap: () => cubit.playLine(index),
              child: SvgAsset(
                ImagePaths.icPlay,
                iconSize: 20,
                color: isActive ? AppColors.primary : AppColors.greyForText,
              )),
          Gaps.dp8,
          Expanded(
            child: GestureDetector(
              onTap: () => cubit.jumpToSubtitle(index),
              child: RichText(
                text: TextSpan(
                  children: subtitle.text.split(' ').map((word) {
                    return TextSpan(
                      text: '$word ',
                      style: TextStyle(
                        fontSize: cubit.state.fontSize,
                        fontWeight:
                            isActive ? FontWeight.bold : FontWeight.w100,
                        color: isActive
                            ? Colors.white
                            : AppColors.primary.withOpacity(0.5),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          //icGrammar icon
          Gaps.dp8,
          TranslationButton(
            subtitle: subtitle,
            cubit: cubit,
          ),
          Gaps.dp8,
          GrammarButton(
            subtitle: subtitle,
            cubit: cubit,
          ),
        ],
      ),
    );
  }
}
