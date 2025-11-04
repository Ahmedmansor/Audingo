import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/modules/listen/presentation/widgets/audio_controls_widget.dart';
import 'package:audingo/modules/listen/presentation/widgets/grammar_button.dart';
import 'package:audingo/modules/listen/presentation/widgets/lyrics_item_row.dart';
import 'package:audingo/modules/listen/presentation/widgets/seek_bar_widget.dart';
import 'package:audingo/modules/listen/presentation/widgets/translation_button.dart';
import 'package:audingo/modules/listen/presentation/widgets/vocabulary_bubble_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class ListenArgs {
  final String? title;
  final String songUrl;
  final String subtitleFile;
  const ListenArgs(
      {this.title, required this.songUrl, required this.subtitleFile});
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
      create: (context) => ListenCubit(
          songUrl: args.songUrl,
          subtitleFile: args.subtitleFile,
          title: args.title),
      child: Scaffold(
        appBar: ScreenAppBar(
          args.title ?? '',
          hideBackButton: false,
        ),
        body: BlocBuilder<ListenCubit, ListenState>(
          builder: (context, state) {
            final cubit = context.read<ListenCubit>();
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    state.errorMessage!,
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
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
                      itemCount: state.subtitles.length,
                      itemScrollController: cubit.scrollController,
                      itemBuilder: (context, index) {
                        return LyricsItemRow(
                          subtitle: state.subtitles[index],
                          index: index,
                          currentIndex: state.currentIndex,
                          cubit: cubit,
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
