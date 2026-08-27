import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_fillable_slot.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_known_letter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A word-based display that groups characters by words
/// Preserves natural word spacing for multi-word phrases
class QuizWordDisplay extends StatelessWidget {
  final QuizCubit cubit;
  final void Function(int) onMoveToNext;
  final void Function(int) onMoveToPreviousAndClear;

  const QuizWordDisplay({
    super.key,
    required this.cubit,
    required this.onMoveToNext,
    required this.onMoveToPreviousAndClear,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        if (state.separatedChars.isEmpty) {
          return const SizedBox();
        }

        final words = _groupCharactersByWords(state.separatedChars);

        return Wrap(
          key: ValueKey('wrap_${state.currentQuestionIndex}_${state.currentAnswer}'),
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: words.map((word) => _buildWord(word, state)).toList(),
        );
      },
    );
  }

  /// Groups characters into words, splitting by spaces
  List<List<WordChar>> _groupCharactersByWords(List<String> chars) {
    final List<List<WordChar>> words = [];
    List<WordChar> currentWord = [];

    for (int i = 0; i < chars.length; i++) {
      if (chars[i] == ' ') {
        if (currentWord.isNotEmpty) {
          words.add(currentWord);
          currentWord = [];
        }
      } else {
        currentWord.add(WordChar(
          char: chars[i],
          index: i,
        ));
      }
    }

    if (currentWord.isNotEmpty) {
      words.add(currentWord);
    }

    return words;
  }

  Widget _buildWord(List<WordChar> wordChars, QuizState state) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: wordChars.map((wordChar) {
        if (wordChar.char.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: QuizFillableSlot(
              key: ValueKey(
                  'slot_${state.currentQuestionIndex}_${wordChar.index}'),
              cubit: cubit,
              index: wordChar.index,
              onMoveToNext: () => onMoveToNext(wordChar.index),
              onMoveToPreviousAndClear: () =>
                  onMoveToPreviousAndClear(wordChar.index),
            ),
          );
        } else {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            child: QuizKnownLetter(
              key: ValueKey(
                  'known_${state.currentQuestionIndex}_${wordChar.index}'),
              character: wordChar.char,
            ),
          );
        }
      }).toList(),
    );
  }
}

/// Helper class to represent a character in a word with its index
class WordChar {
  final String char;
  final int index;

  WordChar({
    required this.char,
    required this.index,
  });
}

