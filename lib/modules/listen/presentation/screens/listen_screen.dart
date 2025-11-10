import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/core/di/di.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:fimber/fimber.dart';
import 'package:audingo/modules/listen/presentation/widgets/audio_controls_widget.dart';
import 'package:audingo/modules/listen/presentation/widgets/grammar_button.dart';
import 'package:audingo/modules/listen/presentation/widgets/lyrics_item_row.dart';
import 'package:audingo/modules/listen/presentation/widgets/seek_bar_widget.dart';
import 'package:audingo/modules/listen/presentation/widgets/translation_button.dart';
import 'package:audingo/modules/listen/presentation/widgets/vocabulary_bubble_widget.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class ListenArgs {
  final String? title;
  final String songUrl;
  final String educationItemId;
  final bool hideAppBar;
  const ListenArgs({
    this.title,
    required this.songUrl,
    required this.educationItemId,
    this.hideAppBar = false,
  });
}

class ListenScreen extends StatelessWidget {
  final ListenArgs args;
  final Function(ListenCubit)? onCubitCreated;
  final Key? blocProviderKey; // Key for BlocProvider to access context

  const ListenScreen({
    super.key,
    required this.args,
    this.onCubitCreated,
    this.blocProviderKey,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      key: blocProviderKey, // Use the key passed from parent
      create: (context) {
        // Get a fresh instance from GetIt factory
        final cubit = getIt<ListenCubit>();
        Fimber.d(
            'ListenScreen: Created ListenCubit instance for songUrl: ${args.songUrl}, educationItemId: ${args.educationItemId}');
        cubit.initializeWithArgs(
          songUrl: args.songUrl,
          educationItemId: args.educationItemId,
          title: args.title,
        );
        // Notify parent that cubit was created
        onCubitCreated?.call(cubit);
        return cubit;
      },
      child: Scaffold(
        appBar: args.hideAppBar
            ? null
            : ScreenAppBar(
                args.title ?? '',
                hideBackButton: false,
              ),
        body: BlocBuilder<ListenCubit, ListenState>(
          builder: (context, state) {
            // Show download loading indicator
            if (state.isDownloading) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    Gaps.dp16,
                    Text(
                      'Downloading lesson audio, please wait...',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white70,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            if (state.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state.hasError && state.failure != null) {
              // Use ListenFailure.when() to handle different error types cleanly
              final isInternetError = state.failure!.when(
                noInternetConnection: () => true,
                failedToLoadAudio: () => false,
                failedToDownloadAudio: () => false,
                failedToLoadSubtitles: () => false,
                unknown: () => false,
              );

              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isInternetError ? Icons.wifi_off : Icons.error_outline,
                        size: 64,
                        color: isInternetError
                            ? Colors.orange.shade300
                            : Colors.red.shade300,
                      ),
                      Gaps.dp16,
                      Text(
                        state.failure!.when(
                          noInternetConnection: () => 'No Internet Connection',
                          failedToLoadAudio: () =>
                              Localization.keys.errorLoadingSubtitles,
                          failedToDownloadAudio: () =>
                              Localization.keys.errorLoadingSubtitles,
                          failedToLoadSubtitles: () =>
                              Localization.keys.errorLoadingSubtitles,
                          unknown: () => Localization.keys.unknownError,
                        ),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      Gaps.dp8,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          state.failure!.when(
                            noInternetConnection: () =>
                                'Please check your internet connection and try again. The audio file needs to be downloaded first.',
                            failedToLoadAudio: () => state.failure!.message,
                            failedToDownloadAudio: () => state.failure!.message,
                            failedToLoadSubtitles: () => state.failure!.message,
                            unknown: () => state.failure!.message,
                          ),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.white70,
                                  ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Gaps.dp24,
                      ElevatedButton(
                        onPressed: () {
                          // Clear error state and retry
                          context.read<ListenCubit>().loadSubtitles(
                                songUrl: args.songUrl,
                                educationItemId: args.educationItemId,
                                title: args.title,
                              );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          Localization.keys.retry,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final subtitles = state.subtitles;
            if (subtitles == null || subtitles.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final cubit = context.read<ListenCubit>();
            return Column(
              children: [
                // Lyrics Display
                Expanded(
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is ScrollUpdateNotification ||
                          notification is ScrollStartNotification) {
                        // Hide translation, grammar, and vocabulary bubbles on scroll
                        TranslationButton.hideAllTranslations();
                        GrammarButton.hideAllGrammarNotes();
                        VocabularyBubbleWidget.hideAllVocabularyBubbles();
                      }
                      return false;
                    },
                    child: ScrollablePositionedList.builder(
                      itemCount: subtitles.length,
                      itemScrollController: cubit.scrollController,
                      itemPositionsListener: cubit.itemPositionsListener,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: double.infinity,
                          child: LyricsItemRow(
                            key: ValueKey('lyrics_row_$index'),
                            subtitle: subtitles[index],
                            index: index,
                            currentIndex: state.currentIndex,
                            fontSize: state.fontSize,
                            cubit: cubit,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Seek Bar at bottom
                SeekBarWidget(
                  position: state.position,
                  duration: state.duration,
                  cubit: cubit,
                ),

                // Bottom Controls
                AudioControlsWidget(
                  isPlaying: state.isPlaying,
                  playbackRate: state.playbackRate,
                  fontSize: state.fontSize,
                  cubit: cubit,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
