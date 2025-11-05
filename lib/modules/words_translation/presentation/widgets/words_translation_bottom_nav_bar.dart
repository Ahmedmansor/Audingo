import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/buttons/custom_general_button.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/listen/presentation/screens/listen_screen.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/widgets/custom_quiz_button.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WordsTranslationBottomNavBar extends StatelessWidget {
  const WordsTranslationBottomNavBar({
    super.key,
    required this.cubit,
    required this.allQuestionsList,
    required this.allAnswersList,
    this.videoId,
    required this.subtitleFile,
    required this.songName,
    required this.title,
    this.mainSubtitleAudioFile,
    this.mainSubtitleFile,
    this.vocabSubtitleFile,
    this.msSubtitleFile,
    this.povSubtitleFile,
    this.vocabSubtitleAudioFile,
    this.msSubtitleAudioFile,
    this.povSubtitleAudioFile,
  });

  final QuizCubit cubit;
  final String title;
  final List<String> allQuestionsList;
  final List<String> allAnswersList;
  final String? videoId;
  final String? subtitleFile;
  final String? songName;
  final String? mainSubtitleFile;
  final String? vocabSubtitleFile;
  final String? msSubtitleFile;
  final String? povSubtitleFile;
  final String? mainSubtitleAudioFile;
  final String? vocabSubtitleAudioFile;
  final String? msSubtitleAudioFile;
  final String? povSubtitleAudioFile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[700],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Padding(
        padding:
            const EdgeInsets.only(bottom: 16, left: 16, right: 16, top: 16),
        child: BlocBuilder<QuizCubit, QuizState>(
          builder: (context, state) {
            return Row(
              children: [
                Expanded(
                  child: CustomQuizButton(
                    textColor: Colors.black,
                    color: AppColors.primary,
                    borderRadius: videoId == null || subtitleFile != null
                        ? const BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                          )
                        : BorderRadius.circular(8),
                    text: Localization.keys.startQuiz,
                    onTap: () {
                      // Simple direct state access instead of complex state.when()
                      if (cubit.state.selectedQuestions.length < 3) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(
                            Localization.keys.pleaseSelectThreeWordsAtLeast,
                          ),
                          duration: Duration(seconds: 2),
                        ));
                      } else {
                        cubit.getAnswersForSelectedQuestions(
                            allQuestions: allQuestionsList,
                            allAnswers: allAnswersList);

                        cubit.state.selectedQuestions.isEmpty ||
                                cubit.state.selectedQuestions.length < 3
                            ? null
                            : QuizRoute().push(context);

                        cubit.prepareString();
                        // cubit.currentQuestionIndex = 0;
                        // cubit.selectedAnswers = [];
                      }
                    },
                  ),
                ),
                Gaps.dp2,
                if (songName != null && subtitleFile != null)
                  Expanded(
                    child: CustomQuizButton(
                      textColor: Colors.black,
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(24),
                      ),
                      text: Localization.keys.listen,
                      onTap: () {
                        // Extract educationItemId from subtitleFile (format: "supabase://{id}")
                        final educationItemId =
                            subtitleFile!.startsWith('supabase://')
                                ? subtitleFile!.replaceFirst('supabase://', '')
                                : subtitleFile!;

                        ListenRoute(
                          $extra: ListenArgs(
                            title: title,
                            songUrl: songName!,
                            educationItemId: educationItemId,
                          ),
                        ).push(context);
                      },
                    ),
                  ),
                // if (videoId != null)
                //   Expanded(
                //     child: CustomGeneralButton(
                //       textColor: Colors.black,
                //       color: AppColors.primary,
                //       // radius: 8,
                //       // borderRadius: const BorderRadius.only(
                //       //   topRight: Radius.circular(24),
                //       // ),
                //       title: 'Watch Video',
                //       onPressed: () {
                //         // NavigationUtils.goTo(
                //         //     context,
                //         //     YouTubePlayerScreen(
                //         //       videoId: videoId!,
                //         //     ));

                //         // TODO: Implement hint sound
                //         //  cubit.playHintSound();
                //       },
                //     ),
                //   ),

                // AJ Hog THe Effortless English
                if (mainSubtitleAudioFile != null)
                  Expanded(
                    child: CustomGeneralButton(
                      textColor: Colors.black,
                      color: AppColors.primary,
                      // radius: 8,
                      // borderRadius: const BorderRadius.only(
                      //   topRight: Radius.circular(24),
                      // ),
                      title: 'Stream',
                      onPressed: () {
                        // NavigationUtils.goTo(
                        //   context,
                        //   AjHogStreamView(
                        //     title: title,
                        //     mainSubtitleFile: mainSubtitleFile!,
                        //     vocabSubtitleFile: vocabSubtitleFile!,
                        //     msSubtitleFile: msSubtitleFile!,
                        //     povSubtitleFile: povSubtitleFile,
                        //     mainSubtitleAudioFile: mainSubtitleAudioFile!,
                        //     vocabSubtitleAudioFile: vocabSubtitleAudioFile!,
                        //     msSubtitleAudioFile: msSubtitleAudioFile!,
                        //     povSubtitleAudioFile: povSubtitleAudioFile,
                        //   ),
                        // );

                        // TODO: Implement hint sound
                        // cubit.playHintSound();
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
