import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/core/di/di.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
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
  const ListenArgs({
    this.title,
    required this.songUrl,
    required this.educationItemId,
  });
}

class ListenScreen extends StatelessWidget {
  const ListenScreen({
    super.key,
    required this.args,
  });
  final ListenArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<ListenCubit>();
        cubit.initializeWithArgs(
          songUrl: args.songUrl,
          educationItemId: args.educationItemId,
          title: args.title,
        );
        return cubit;
      },
      child: Scaffold(
        appBar: ScreenAppBar(
          args.title ?? '',
          hideBackButton: false,
        ),
        body: BlocBuilder<ListenCubit, ListenState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red.shade300,
                    ),
                    Gaps.dp16,
                    Text(
                      Localization.keys.errorLoadingSubtitles,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Gaps.dp8,
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        state.errorMessage ?? Localization.keys.unknownError,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Gaps.dp24,
                    ElevatedButton(
                      onPressed: () {
                        context.read<ListenCubit>().loadSubtitles(
                              songUrl: args.songUrl,
                              educationItemId: args.educationItemId,
                              title: args.title,
                            );
                      },
                      child: Text(
                        Localization.keys.retry,
                      ),
                    ),
                  ],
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
                      itemPositionsListener: ItemPositionsListener.create(),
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
