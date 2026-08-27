import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/listen/presentation/screens/listen_screen.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/screens/quiz_screen.dart';
import 'package:audingo/modules/quiz/presentation/widgets/custom_quiz_button.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/modules/aj_hoge/presentation/screens/aj_episode_stream_screen.dart';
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
    this.ajEpisodeDetail,
  });

  final QuizCubit cubit;
  final String title;
  final List<String> allQuestionsList;
  final List<String> allAnswersList;
  final String? videoId;
  final String? subtitleFile;
  final String? songName;
  final AjEpisodeDetail? ajEpisodeDetail;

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
                      if (cubit.state.selectedQuestions.length < 3) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(
                            Localization.keys.pleaseSelectThreeWordsAtLeast,
                          ),
                          duration: const Duration(seconds: 2),
                        ));
                        return;
                      }

                      final educationItemId = subtitleFile != null
                          ? (subtitleFile!.startsWith('supabase://')
                              ? subtitleFile!.replaceFirst('supabase://', '')
                              : subtitleFile!)
                          : '';

                      QuizRoute(
                        $extra: QuizArgs(
                          educationItemId: educationItemId,
                          title: title,
                          selectedWords:
                              List<String>.from(cubit.state.selectedQuestions),
                        ),
                      ).push(context);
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

                // AJ Hoge Stream Button
                if (ajEpisodeDetail != null &&
                    ajEpisodeDetail!.sections.isNotEmpty)
                  Expanded(
                    child: CustomQuizButton(
                      textColor: Colors.black,
                      color: AppColors.primary,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(24),
                      ),
                      text: 'Stream',
                      onTap: () {
                        final streamArgs = AjEpisodeStreamArgs(
                          episodeDetail: ajEpisodeDetail!,
                        );

                        AjEpisodeStreamRoute($extra: streamArgs).push(context);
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
