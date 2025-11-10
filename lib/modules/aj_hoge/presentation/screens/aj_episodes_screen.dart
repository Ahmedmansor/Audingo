import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/core/di/di.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode_detail.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_cubit.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episodes_state.dart';
import 'package:audingo/modules/aj_hoge/presentation/cubits/aj_episode_details_cubit.dart';
import 'package:audingo/modules/words_translation/presentation/screens/words_translation_screen.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AjEpisodesScreen extends StatelessWidget {
  const AjEpisodesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<AjEpisodesCubit>();
        // Fetch episodes when the screen is created
        cubit.fetchEpisodes();
        return cubit;
      },
      child: Scaffold(
        appBar: ScreenAppBar(
          'AJ Hoge Lessons',
          hideBackButton: false,
        ),
        body: BlocBuilder<AjEpisodesCubit, AjEpisodesState>(
          builder: (context, state) {
            return state.when(
              initial: () => _buildLoadingIndicator(),
              loading: () => _buildLoadingIndicator(),
              loaded: (episodes) {
                if (episodes.isEmpty) {
                  return _buildEmptyState(context);
                }
                return _buildEpisodesList(context, episodes);
              },
              error: (message) => _buildErrorState(context, message),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.book_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            Gaps.dp16,
            Text(
              Localization.keys.noAjEpisodesAvailable,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    final cubit = context.read<AjEpisodesCubit>();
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
                Icons.error_outline,
                size: 48,
                color: AppColors.mutedRedRose,
              ),
            ),
            Gaps.dp24,
            Text(
              Localization.keys.errorLoadingAjEpisodes,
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
              onPressed: () => cubit.fetchEpisodes(),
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
    );
  }

  Widget _buildEpisodesList(BuildContext context, List<AjEpisode> episodes) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      itemCount: episodes.length,
      itemBuilder: (context, index) {
        final episode = episodes[index];
        return _buildEpisodeCard(context, episode);
      },
    );
  }

  Widget _buildEpisodeCard(BuildContext context, AjEpisode episode) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.darkGreyLight,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleEpisodeTap(context, episode),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Episode Image or Icon
                _buildEpisodeImage(episode),
                Gaps.dp16,
                // Episode Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        episode.title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (episode.levelTag != null) ...[
                        Gaps.dp4,
                        _buildLevelTag(context, episode.levelTag!),
                      ],
                    ],
                  ),
                ),
                Gaps.dp12,
                // Arrow Icon
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.mediumGray,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEpisodeImage(AjEpisode episode) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.primary.withValues(alpha: 0.2),
      ),
      child: episode.image != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                episode.image!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildDefaultIcon(),
              ),
            )
          : _buildDefaultIcon(),
    );
  }

  Widget _buildDefaultIcon() {
    return Center(
      child: Icon(
        Icons.book,
        color: AppColors.primary,
        size: 30,
      ),
    );
  }

  Widget _buildLevelTag(BuildContext context, String levelTag) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        levelTag,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }

  Future<void> _handleEpisodeTap(
      BuildContext context, AjEpisode episode) async {
    // Show loading dialog while fetching episode details
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      // Fetch episode details
      final detailsCubit = getIt<AjEpisodeDetailsCubit>();
      await detailsCubit.fetchEpisodeDetails(episode.id);

      // Close loading dialog
      if (context.mounted) {
        Navigator.of(context).pop();
      }

      // Check the state and navigate
      final state = detailsCubit.state;
      state.when(
        initial: () {},
        loading: () {},
        loaded: (episodeDetail) {
          // Convert episode detail to WordsTranslationArgs
          final args = _convertEpisodeDetailToWordsTranslationArgs(
            episodeDetail,
          );

          // Navigate to words translation screen
          if (context.mounted) {
            WordsTranslationRoute($extra: args).push(context);
          }
        },
        error: (message) {
          // Show error
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: $message'),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        },
      );
    } catch (error) {
      // Close loading dialog
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $error'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  /// Convert AjEpisodeDetail to WordsTranslationArgs
  WordsTranslationArgs _convertEpisodeDetailToWordsTranslationArgs(
      AjEpisodeDetail episodeDetail) {
    // Convert vocabulary words to the format expected by WordsTranslationArgs
    final words = episodeDetail.vocabularyWords
        .map((vw) => {
              'Arabic': vw.arabic,
              'english': vw.english,
              if (vw.example != null) 'Example': vw.example,
            })
        .toList();

    return WordsTranslationArgs(
      title: episodeDetail.episode.title,
      words: words,
      allQuestionsList: episodeDetail.questions,
      allAnswersList: episodeDetail.answers,
      ajEpisodeDetail: episodeDetail,
    );
  }
}
