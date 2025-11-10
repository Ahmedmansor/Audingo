import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/home/presentation/cubits/home_cubit.dart';
import 'package:audingo/modules/home/presentation/cubits/home_state.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/home/presentation/widgets/song_and_lyrics_in_discover_screen_view.dart';
import 'package:audingo/modules/home/presentation/widgets/title_and_see_all_bar_widget.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  bool _hasLoaded = false;

  @override
  void initState() {
    super.initState();
    // Load education items only once when screen is first created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasLoaded && mounted) {
        _hasLoaded = true;
        context.read<HomeCubit>().loadEducationItems();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final singleEducationNavigateToCubit = QuizCubit.get(context);

    return Scaffold(
      appBar: ScreenAppBar(
        Localization.keys.discover,
        hideBackButton: true,
        leading: SvgAsset(
          ImagePaths.icLogo,
          iconSize: 30,
          color: AppColors.primary,
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return state.when(
            initial: () => _buildLoadingIndicator(),
            loading: () => _buildLoadingIndicator(),
            loaded: (educationItems) {
              // Filter items to only show "song" category for Learn with Music section
              final songItems = educationItems
                  .where((item) => item.category == 'song')
                  .toList();

              // Convert EducationItem to EducationItemModel for compatibility
              final educationItemsModel = songItems
                  .map((item) => _convertToEducationItemModel(item))
                  .toList();

              return ListView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                children: [
                  Gaps.dp24,
                  // Learn with Music Section
                  SongsAndLyricsInDiscoverScreenView(
                    singleEducationNavigateToCubit:
                        singleEducationNavigateToCubit,
                    text: Localization.keys.learnWithMusic,
                    educationItemsModel: educationItemsModel,
                  ),
                  Gaps.dp24,
                  // Listening Time Category Section
                  _ListeningTimeCategory(),
                  Gaps.dp24,
                  // AJ Hoge Lessons Section
                  _AjHogeLessonsSection(),
                  Gaps.dp32,
                ],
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
                      Localization.keys.errorLoadingEducationItems,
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
                      onPressed: () => context.read<HomeCubit>().refresh(),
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

  /// Helper method to build loading indicator
  Widget _buildLoadingIndicator() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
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
      // The ListenScreen will need to be updated to load from Supabase
      subtitleFile: 'supabase://${item.id}', // Special identifier for Supabase
      songUrl: item.songUrl,
    );
  }
}

/// Widget for Listening Time category section
class _ListeningTimeCategory extends StatelessWidget {
  const _ListeningTimeCategory();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleAndSeeAllBarWidget(
          title: 'Listening Time 🎧',
          onTap: () {
            LevelSelectionRoute(category: 'listening_time').push(context);
          },
        ),
        Gaps.dp16,
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.3),
                blurRadius: 16,
                offset: const Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Material(
            color: AppColors.darkGreyLight,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: () {
                LevelSelectionRoute(category: 'listening_time').push(context);
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.9),
                      AppColors.primaryDark.withValues(alpha: 0.8),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withValues(alpha: 0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.headphones,
                        color: AppColors.white,
                        size: 32,
                      ),
                    ),
                    Gaps.dp20,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            Localization.keys.listeningTime,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 22,
                                  letterSpacing: 0.5,
                                ),
                          ),
                          Gaps.dp8,
                          Text(
                            Localization.keys
                                .practiceYourListeningSkillsWithAudioContent,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color:
                                      AppColors.white.withValues(alpha: 0.95),
                                  fontSize: 15,
                                  height: 1.4,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Gaps.dp12,
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.25),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withValues(alpha: 0.2),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Widget for AJ Hoge Lessons section
class _AjHogeLessonsSection extends StatelessWidget {
  const _AjHogeLessonsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleAndSeeAllBarWidget(
          title: 'AJ Hoge Lessons 📚',
          onTap: () {
            AjEpisodesRoute().push(context);
          },
        ),
        Gaps.dp16,
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.3),
                blurRadius: 16,
                offset: const Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Material(
            color: AppColors.darkGreyLight,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: () {
                AjEpisodesRoute().push(context);
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.9),
                      AppColors.primaryDark.withValues(alpha: 0.8),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withValues(alpha: 0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.book,
                        color: AppColors.white,
                        size: 32,
                      ),
                    ),
                    Gaps.dp20,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AJ Hoge Lessons',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 22,
                                  letterSpacing: 0.5,
                                ),
                          ),
                          Gaps.dp8,
                          Text(
                            'Learn English with AJ Hoge\'s proven method',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color:
                                      AppColors.white.withValues(alpha: 0.95),
                                  fontSize: 15,
                                  height: 1.4,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Gaps.dp12,
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.25),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withValues(alpha: 0.2),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        EmptySpaceForTheNavBar(),
      ],
    );
  }
}

class EmptySpaceForTheNavBar extends StatelessWidget {
  const EmptySpaceForTheNavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gaps.dp48,
        Gaps.dp48,
      ],
    );
  }
}
