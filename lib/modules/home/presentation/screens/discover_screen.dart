import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/entity/education_item_model.dart';
import 'package:audingo/modules/home/presentation/cubits/home_cubit.dart';
import 'package:audingo/modules/home/presentation/cubits/home_state.dart';
import 'package:audingo/modules/home/presentation/widgets/aj_hoge_lessons_section_widget.dart';
import 'package:audingo/modules/home/presentation/widgets/audio_by_level_section_widget.dart';
import 'package:audingo/modules/home/presentation/widgets/email_verification_flag_widget.dart';
import 'package:audingo/modules/home/presentation/widgets/empty_space_for_the_nav_bar.dart';
import 'package:audingo/modules/home/presentation/widgets/home_header_widget.dart';
import 'package:audingo/modules/home/presentation/widgets/listening_goals_banner_widget.dart';
import 'package:audingo/modules/home/presentation/widgets/song_and_lyrics_in_discover_screen_view.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_cubit.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  bool _hasLoaded = false;
  bool _isVerificationBannerDismissed = false;

  @override
  void initState() {
    super.initState();
    // Load education items and AJ episodes when screen is first created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasLoaded && mounted) {
        _hasLoaded = true;
        context.read<HomeCubit>().loadEducationItems();
        context.read<AjEpisodesCubit>().fetchEpisodes();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final singleEducationNavigateToCubit = QuizCubit.get(context);
    final authState = context.watch<AuthBloc>().state;
    final authUser = authState.maybeWhen(
      authenticated: (user, isNewUser, isCompleted) => user,
      orElse: () => null,
    );


    final showVerificationBanner = authUser != null &&
        !authUser.isGuest &&
        !authUser.isEmailVerified &&
        !_isVerificationBannerDismissed;

    final userName = (authUser?.fullName != null &&
            authUser!.fullName!.trim().isNotEmpty)
        ? authUser.fullName!.trim().split(' ').first
        : null;


    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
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
                  padding: EdgeInsets.zero,
                  children: [
                    // ── Email Verification Flag Widget ───────────────
                    if (showVerificationBanner)
                      EmailVerificationFlagWidget(
                        email: authUser.email,
                        createdAt: authUser.createdAt,
                        onDismiss: () {
                          setState(() {
                            _isVerificationBannerDismissed = true;
                          });
                        },
                      ),

                    // ── Custom Header (greeting · streak · logo · search · avatar) ─────
                    HomeHeaderWidget(userName: userName),
                    const SizedBox(height: 20),


                    // ── Listening Goals Banner ─────────────────────────
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: ListeningGoalsBannerWidget(),
                    ),
                    const SizedBox(height: 28),

                    // ── Learn with Music ───────────────────────────────
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SongsAndLyricsInDiscoverScreenView(
                        singleEducationNavigateToCubit:
                            singleEducationNavigateToCubit,
                        text: Localization.keys.learnWithMusic,
                        educationItemsModel: educationItemsModel,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ── Audio by Level ─────────────────────────────────
                    const AudioByLevelSectionWidget(),
                    const SizedBox(height: 28),

                    // ── AJ Hoge Lessons ────────────────────────────────
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: AjHogeLessonsSectionWidget(),
                    ),

                    const EmptySpaceForTheNavBar(),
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
                        decoration: const BoxDecoration(
                          color: AppColors.darkGreyLight,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: AppColors.mutedRedRose,
                        ),
                      ),
                      Gaps.dp24,
                      Text(
                        Localization.keys.errorLoadingEducationItems,
                        style:
                            Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                        textAlign: TextAlign.center,
                      ),
                      Gaps.dp12,
                      Text(
                        message,
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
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
      ),
    );
  }

  /// Helper method to build loading indicator
  Widget _buildLoadingIndicator() {
    return const Center(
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
      subtitleFile: 'supabase://${item.id}', // Special identifier for Supabase
      songUrl: item.songUrl,
    );
  }
}
