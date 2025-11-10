import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:audingo/modules/quiz/presentation/widgets/quiz_word_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Redesigned word-based quiz input grid
/// Displays words with natural spacing and integrated fillable slots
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.white.withAlpha(13),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.white.withAlpha(26),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(26),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          if (state.separatedChars.isEmpty) {
            return const SizedBox();
          }
          return QuizWordDisplay(
            cubit: cubit,
            onMoveToNext: onMoveToNext,
            onMoveToPreviousAndClear: onMoveToPreviousAndClear,
          );
        },
      ),
    );
  }
}
