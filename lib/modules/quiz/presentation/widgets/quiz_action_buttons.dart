import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/widgets/custom_quiz_button.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';

class QuizActionButtons extends StatelessWidget {
  final QuizCubit cubit;

  const QuizActionButtons({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Next button
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          child: CustomQuizButton(
            height: 60,
            color: AppColors.primary.withAlpha(100),
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16),
              topLeft: Radius.circular(16),
            ),
            innerBorderRadius: BorderRadius.only(
              topRight: Radius.circular(16),
              topLeft: Radius.circular(16),
            ),
            onTap: cubit.checkAnswer,
            text: Localization.keys.next,
            fontSize: 18,
          ),
        ),

        // Hint and Show Answer buttons
        Row(
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withAlpha(50),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                  ),
                ),
                child: CustomQuizButton(
                  color: Colors.transparent,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                  ),
                  innerBorderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                  ),
                  onTap: () {
                    cubit.prepareString();
                  },
                  text: Localization.keys.hint,
                  icon: ImagePaths.icLight,
                ),
              ),
            ),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: CustomQuizButton(
                  color: Colors.transparent,
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(16),
                  ),
                  onTap: cubit.showCurrentAnswer,
                  icon: ImagePaths.icVisible,
                  widthOfTheBorder: 2,
                  innerBorderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(16),
                  ),
                  text: Localization.keys.showAnswer,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
