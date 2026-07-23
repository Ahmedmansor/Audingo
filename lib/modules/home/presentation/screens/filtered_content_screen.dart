import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/home/presentation/cubits/filtered_content_cubit.dart';
import 'package:audingo/modules/home/presentation/cubits/filtered_content_state.dart';
import 'package:audingo/modules/home/presentation/widgets/education_list_view_item.dart';
import 'package:audingo/modules/home/presentation/widgets/listening_list_view_item.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/screens/words_translation_screen.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FilteredContentScreen extends StatelessWidget {
  final String category;
  final String levelTag;

  const FilteredContentScreen({
    super.key,
    required this.category,
    required this.levelTag,
  });

  @override
  Widget build(BuildContext context) {
    final filteredContentCubit = context.read<FilteredContentCubit>();
    final quizCubit = QuizCubit.get(context);

    // Load filtered items on first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      filteredContentCubit.loadFilteredItems(category, levelTag);
    });

    return Scaffold(
      appBar: ScreenAppBar(
        category == 'listening_time'
            ? 'Audio Clips - $levelTag'
            : '$category - $levelTag',
      ),
      body: BlocBuilder<FilteredContentCubit, FilteredContentState>(
        builder: (context, state) {
          return state.when(
            initial: () => Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            ),
            loading: () => Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            ),
            loaded: (educationItems) {
              if (educationItems.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.darkGreyLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.info_outline,
                            size: 48,
                            color: AppColors.primary,
                          ),
                        ),
                        Gaps.dp24,
                        Text(
                          Localization.keys.noResultsFound,
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                          textAlign: TextAlign.center,
                        ),
                        Gaps.dp12,
                        Text(
                          Localization.keys.noItemsFound(
                            category,
                            levelTag,
                          ),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.mediumGray,
                                  ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Convert EducationItem to EducationItemModel for compatibility
              final educationItemsModel = educationItems
                  .map((item) => _convertToEducationItemModel(item))
                  .toList();

              final isListening = category == 'listening_time';

              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                itemCount: educationItemsModel.length,
                itemBuilder: (context, index) {
                  final item = educationItemsModel[index];
                  void onItemTap() {
                    // Convert EducationItemModel to WordsTranslationArgs
                    final args = WordsTranslationArgs(
                      title: item.title,
                      words: item.words,
                      allQuestionsList: item.questions,
                      allAnswersList: item.answers,
                      videoId: item.videoId,
                      subtitleFile: item.subtitleFile,
                      songUrl: item.songUrl,
                    );

                    // Navigate using GoRouter
                    WordsTranslationRoute($extra: args).push(context);

                    quizCubit.clearSelectedQuestions();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: isListening
                        ? ListeningListViewItem(
                            title: item.title,
                            image: item.image,
                            level: item.level,
                            onTap: onItemTap,
                          )
                        : EducationListViewItem(
                            title: item.title,
                            image: item.image,
                            level: item.level,
                            onTap: onItemTap,
                          ),
                  );
                },
              ).animate().fadeIn(duration: 600.ms, curve: Curves.easeIn);
            },
            error: (message) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.darkGreyLight,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.error_outline,
                        size: 48,
                        color: AppColors.mutedRedRose,
                      ),
                    ),
                    Gaps.dp24,
                    Text(
                      Localization.keys.errorLoadingContent,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    Gaps.dp12,
                    Text(
                      message,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.mediumGray,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    Gaps.dp24,
                    ElevatedButton(
                      onPressed: () =>
                          filteredContentCubit.refresh(category, levelTag),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(Localization.keys.retry),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Convert EducationItem domain entity to EducationItemModel for compatibility
  EducationItemModel _convertToEducationItemModel(EducationItem item) {
    // Convert vocabulary words to the old format
    final words = item.vocabularyWords
        .map((vw) => {
              'Arabic': vw.arabic,
              'english': vw.english,
              if (vw.example != null) 'Example': vw.example,
            })
        .toList();

    return EducationItemModel(
      title: item.title,
      image: item.image ?? '', // Provide default empty string if null
      words: words,
      answers: item.answers,
      questions: item.questions,
      videoId: item.videoId,
      level: item.level,
      // For now, we'll use the education item ID as subtitle identifier
      subtitleFile: 'supabase://${item.id}', // Special identifier for Supabase
      songUrl: item.songUrl,
    );
  }
}
