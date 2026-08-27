import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/home/presentation/screens/see_all_songs_screen.dart';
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
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleAndSeeAllBarWidget(
          title: text,
          onTap: () {
            if (educationItemsModel.isNotEmpty) {
              SeeAllSongsRoute(
                $extra: SeeAllSongsArgs(educationItems: educationItemsModel),
              ).push(context);
            }
          },
        ),
        Gaps.dp16,
        if (educationItemsModel.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.darkGreyDark,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.darkGreyLight.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.darkGreyLight.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.music_off_rounded,
                    size: 30,
                    color: AppColors.mediumGray,
                  ),
                ),
                Gaps.dp12,
                Text(
                  isArabic
                      ? 'لا توجد أغانٍ متاحة حالياً'
                      : 'No songs available right now',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                Gaps.dp6,
                Text(
                  isArabic
                      ? 'سيتم إضافة أغانٍ تعليمية جديدة قريباً'
                      : 'New educational songs will be added soon',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: AppColors.mediumGray,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        else
          SizedBox(
            height: 220,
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
                    final args = WordsTranslationArgs(
                      title: educationItemsModel[index].title,
                      words: educationItemsModel[index].words,
                      allQuestionsList: educationItemsModel[index].questions,
                      allAnswersList: educationItemsModel[index].answers,
                      videoId: educationItemsModel[index].videoId,
                      subtitleFile: educationItemsModel[index].subtitleFile,
                      songUrl: educationItemsModel[index].songUrl,
                    );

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

