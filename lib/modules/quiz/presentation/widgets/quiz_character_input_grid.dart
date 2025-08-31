import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_character_input_field.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_fixed_character.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuizCharacterInputGrid extends StatelessWidget {
  final QuizCubit cubit;
  final void Function(int) onMoveToNext;
  final void Function(int) onMoveToPreviousAndClear;

  const QuizCharacterInputGrid({
    super.key,
    required this.cubit,
    required this.onMoveToNext,
    required this.onMoveToPreviousAndClear,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.white.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          // Simple check instead of complex state.when()
          if (state.separatedChars.isEmpty) {
            return const SizedBox();
          }
          return _buildCharacterGrid(state.separatedChars, cubit, onMoveToNext,
              onMoveToPreviousAndClear);
        },
      ),
    );
  }

  Widget _buildCharacterGrid(
    List<String> chars,
    QuizCubit cubit,
    void Function(int) onMoveToNext,
    void Function(int) onMoveToPreviousAndClear,
  ) {
    return Wrap(
      spacing: 6,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: List.generate(chars.length, (index) {
        final char = chars[index];

        if (char == '') {
          // Empty field for user input
          return QuizCharacterInputField(
            cubit: cubit,
            index: index,
            onMoveToNext: () => onMoveToNext(index),
            onMoveToPreviousAndClear: () => onMoveToPreviousAndClear(index),
          );
        } else if (char == ' ') {
          // Space character
          return const SizedBox(width: 20);
        } else {
          // Fixed character (already filled)
          return QuizFixedCharacter(character: char);
        }
      }),
    );
  }
}
