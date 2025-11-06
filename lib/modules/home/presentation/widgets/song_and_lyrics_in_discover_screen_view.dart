import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/home/presentation/widgets/education_list_view_item.dart';
import 'package:audingo/modules/home/presentation/widgets/title_and_see_all_bar_widget.dart';
import 'package:audingo/modules/words_translation/presentation/screens/words_translation_screen.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class SongsAndLyricsInDiscoverScreenView extends StatelessWidget {
  const SongsAndLyricsInDiscoverScreenView({
    super.key,
    required this.singleEducationNavigateToCubit,
    required this.text,
    required this.educationItemsModel,
  });

  final QuizCubit singleEducationNavigateToCubit;
  final String text;
  final List<EducationItemModel> educationItemsModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndSeeAllBarWidget(
            title: text,
            onTap: () {
              // NavigationUtils.goTo(
              //           //     context,
              //           //     SeeAllEducationScreen(
              //           //       educationItems: educationItemsModel,
              //           //     ));
            }),
        Gaps.dp16,
        SizedBox(
          // Height for 1:1 aspect ratio items (280px width + title space ~60px)
          height: 350,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            itemCount: educationItemsModel.length,
            itemBuilder: (context, index) {
              return EducationListViewItem(
                title: educationItemsModel[index].title,
                image: educationItemsModel[index].image,
                level: educationItemsModel[index].level,
                onTap: () {
                  // Convert EducationItemModel to WordsTranslationArgs
                  final args = WordsTranslationArgs(
                    title: educationItemsModel[index].title,
                    words: educationItemsModel[index].words,
                    allQuestionsList: educationItemsModel[index].questions,
                    allAnswersList: educationItemsModel[index].answers,
                    videoId: educationItemsModel[index].videoId,
                    subtitleFile: educationItemsModel[index].subtitleFile,
                    songUrl: educationItemsModel[index].songUrl,
                  );

                  // Navigate using GoRouter
                  // GoRouter.of(context).push('/words_translation', extra: args);
                  WordsTranslationRoute($extra: args).push(context);

                  singleEducationNavigateToCubit.clearSelectedQuestions();
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
