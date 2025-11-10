import 'package:audingo/app/navigation/routes.dart';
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
import 'package:lottie/lottie.dart';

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

  @override
  void initState() {
    super.initState();
    // Check if we're returning from a completed quiz
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = QuizCubit.get(context);
      if (cubit.state.isFinished) {
        setState(() {
          _showCelebration = true;
        });
        // Hide celebration after 3 seconds
        Future.delayed(
          const Duration(seconds: 3),
          () {
            if (mounted) {
              setState(() {
                _showCelebration = false;
              });
            }
          },
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var cubit = QuizCubit.get(context);
    return BlocListener<QuizCubit, QuizState>(
      listener: (context, state) {
        // Show celebration when returning from a completed quiz
        if (state.isFinished && !_showCelebration) {
          setState(() {
            _showCelebration = true;
          });
          // Hide celebration after 3 seconds
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) {
              setState(() {
                _showCelebration = false;
              });
            }
          });
        }
      },
      child: Scaffold(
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

            // Celebration overlay
            if (_showCelebration)
              Container(
                color: Colors.black.withValues(alpha: 0.8),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/animation/Success_celebration.lottie',
                        width: 200,
                        height: 200,
                        repeat: false,
                      ),
                      Gaps.dp20,
                      Text(
                        Localization.keys.quizCompleted,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Gaps.dp10,
                      Text(
                        Localization.keys.congratulations,
                        style: TextStyle(
                          color: Colors.yellow,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
