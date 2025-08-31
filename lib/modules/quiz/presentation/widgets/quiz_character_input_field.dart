import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuizCharacterInputField extends StatelessWidget {
  final QuizCubit cubit;
  final int index;
  final void Function() onMoveToNext;
  final void Function() onMoveToPreviousAndClear;

  const QuizCharacterInputField({
    super.key,
    required this.cubit,
    required this.index,
    required this.onMoveToNext,
    required this.onMoveToPreviousAndClear,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        // Simple check instead of complex state.when()
        if (state.controllers.isEmpty || state.focusNodes.isEmpty) {
          return const SizedBox();
        }
        return _buildInputField(state.controllers, state.focusNodes);
      },
    );
  }

  Widget _buildInputField(
      List<TextEditingController> controllers, List<FocusNode> focusNodes) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: focusNodes[index].hasFocus ? 44 : 40,
      height: focusNodes[index].hasFocus ? 48 : 44,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Focus(
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.backspace) {
              if (controllers[index].text.isEmpty) {
                // If current field is empty, go to previous filled field and clear it
                onMoveToPreviousAndClear();
                return KeyEventResult.handled;
              } else {
                // Clear current field
                controllers[index].clear();
                return KeyEventResult.handled;
              }
            }
          }
          return KeyEventResult.ignored;
        },
        child: TextField(
          controller: controllers[index],
          focusNode: focusNodes[index],
          textAlign: TextAlign.center,
          maxLength: 1,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.black,
            letterSpacing: 1,
          ),
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              // Move to next empty field
              onMoveToNext();
            }
          },
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              onMoveToNext();
            }
          },
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]')),
          ],
        ),
      ),
    );
  }
}
