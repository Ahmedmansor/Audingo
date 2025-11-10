import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/word_translation_list_item.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/words_translation_bottom_nav_bar.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dotlottie_loader/dotlottie_loader.dart';
import 'package:lottie/lottie.dart' as lottie;

class WordsTranslationArgs {
  final String title;
  final List<Map<dynamic, dynamic>> words;
  final List<String> allQuestionsList;
  final List<String> allAnswersList;
  final String? videoId;
  final String? subtitleFile;
  final String? songUrl;
  // AJ Hoge episode detail - contains all sections with proper data
  final AjEpisodeDetail? ajEpisodeDetail;
  const WordsTranslationArgs({
    required this.title,
    required this.words,
    required this.allQuestionsList,
    required this.allAnswersList,
    this.videoId,
    this.subtitleFile,
    this.songUrl,
    this.ajEpisodeDetail,
  });
}

class WordsTranslationScreen extends StatefulWidget {
  const WordsTranslationScreen({
    super.key,
    required this.args,
  });
  final WordsTranslationArgs args;

  @override
  State<WordsTranslationScreen> createState() => _WordsTranslationScreenState();
}

class _WordsTranslationScreenState extends State<WordsTranslationScreen> {
  bool _showCelebration = false;
  bool _hasShownCelebration = false;

  @override
  void initState() {
    super.initState();
    // Check if lesson has changed and clear selected questions if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = QuizCubit.get(context);
      cubit.checkAndClearIfLessonChanged(widget.args.title);
    });
  }

  void _showCelebrationAnimation(QuizCubit cubit) {
    if (_hasShownCelebration) return;

    _hasShownCelebration = true;
    setState(() {
      _showCelebration = true;
    });

    // Hide celebration after 3 seconds and reset quiz
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showCelebration = false;
        });
        // Reset quiz after celebration is hidden
        cubit.resetQuiz();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = QuizCubit.get(context);
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        // Check state on every build to catch quiz completion
        // Use postFrameCallback to avoid setState during build
        if (state.isFinished && !_hasShownCelebration) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_hasShownCelebration) {
              _showCelebrationAnimation(cubit);
            }
          });
        }

        return Scaffold(
          bottomNavigationBar: WordsTranslationBottomNavBar(
            title: widget.args.title,
            cubit: cubit,
            allQuestionsList: widget.args.allQuestionsList,
            allAnswersList: widget.args.allAnswersList,
            videoId: widget.args.videoId,
            subtitleFile: widget.args.subtitleFile,
            songName: widget.args.songUrl,
            ajEpisodeDetail: widget.args.ajEpisodeDetail,
          ),
          appBar: ScreenAppBar(
            widget.args.title,
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: IconButton(
                  onPressed: () => SettingsRoute().push(context),
                  icon: SvgAsset(
                    ImagePaths.icSettings,
                    color: Theme.of(context).iconTheme.color,
                  ),
                ),
              )
            ],
          ),
          body: Stack(
            children: [
              // Main content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ListView.builder(
                  itemCount: widget.args.words.length,
                  itemBuilder: (context, index) {
                    return WordTranslationListItem(
                      words: widget.args.words,
                      index: index,
                    );
                  },
                ),
              ),

              // Celebration overlay - must be on top
              if (_showCelebration) _buildCelebrationOverlay(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCelebrationOverlay() {
    final screenSize = MediaQuery.of(context).size;
    return Positioned.fill(
      child: Stack(
        children: [
          // Lottie animation - centered on screen
          Center(
            child: DotLottieLoader.fromAsset(
              'assets/animation/Success_celebration.lottie',
              frameBuilder: (BuildContext context, DotLottie? dotlottie) {
                if (dotlottie != null) {
                  // Display the animation using Lottie.memory - centered
                  return lottie.Lottie.memory(
                    dotlottie.animations.values.single,
                    width: screenSize.width,
                    height: screenSize.height,
                    repeat: false,
                    fit: BoxFit.contain,
                  );
                } else {
                  // Show loading indicator while loading
                  return const CircularProgressIndicator(
                    color: AppColors.primary,
                  );
                }
              },
            ),
          ),
          // Text overlay at the bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Localization.keys.quizCompleted,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  Gaps.dp10,
                  Text(
                    Localization.keys.congratulations,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
