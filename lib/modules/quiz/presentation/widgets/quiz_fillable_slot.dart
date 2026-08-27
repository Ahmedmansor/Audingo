import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/quiz/presentation/cubits/quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A stylized, rounded fillable slot for missing letters
/// Designed to be integrated seamlessly within words
class QuizFillableSlot extends StatefulWidget {
  final QuizCubit cubit;
  final int index;
  final void Function() onMoveToNext;
  final void Function() onMoveToPreviousAndClear;

  const QuizFillableSlot({
    super.key,
    required this.cubit,
    required this.index,
    required this.onMoveToNext,
    required this.onMoveToPreviousAndClear,
  });

  @override
  State<QuizFillableSlot> createState() => _QuizFillableSlotState();
}

class _QuizFillableSlotState extends State<QuizFillableSlot>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _successController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _colorAnimation;
  bool _hasValue = false;
  bool _wasCorrect = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _successController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(
        parent: _successController,
        curve: Curves.elasticOut,
      ),
    );

    _colorAnimation = ColorTween(
      begin: AppColors.white.withAlpha(26),
      end: Colors.green.withAlpha(204),
    ).animate(
      CurvedAnimation(
        parent: _successController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _successController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        if (state.controllers.isEmpty ||
            state.focusNodes.isEmpty ||
            widget.index >= state.controllers.length ||
            widget.index >= state.focusNodes.length) {
          return const SizedBox();
        }

        final controller = state.controllers[widget.index];
        final focusNode = state.focusNodes[widget.index];
        final hasFocus = focusNode.hasFocus;
        final hasText = controller.text.isNotEmpty;
        final isCorrect = state.isCorrect && hasText;

        // Update hasValue state and trigger pulse animation
        if (hasText != _hasValue) {
          _hasValue = hasText;
          if (_hasValue) {
            _pulseController.forward().then((_) {
              _pulseController.reverse();
            });
          }
        }

        // Trigger success animation when answer is correct
        if (isCorrect && !_wasCorrect) {
          _wasCorrect = true;
          _successController.forward();
        } else if (!isCorrect && _wasCorrect) {
          _wasCorrect = false;
          _successController.reset();
        }

        return AnimatedBuilder(
          animation: Listenable.merge([_pulseAnimation, _successController]),
          builder: (context, child) {
            final scale = hasFocus
                ? 1.05
                : isCorrect
                    ? _scaleAnimation.value
                    : 1.0;

            return Transform.scale(
              scale: scale,
              child: _buildSlot(
                controller: controller,
                focusNode: focusNode,
                hasFocus: hasFocus,
                hasText: hasText,
                isCorrect: isCorrect,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSlot({
    required TextEditingController controller,
    required FocusNode focusNode,
    required bool hasFocus,
    required bool hasText,
    required bool isCorrect,
  }) {
    final color = isCorrect
        ? _colorAnimation.value ?? Colors.green.withAlpha(204)
        : hasFocus
            ? AppColors.primary.withAlpha(77)
            : AppColors.white.withAlpha(26);

    final borderColor = isCorrect
        ? Colors.green
        : hasFocus
            ? AppColors.primary
            : AppColors.white.withAlpha(77);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      width: hasFocus ? 36 : 32,
      height: hasFocus ? 40 : 36,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor,
          width: hasFocus ? 2 : (isCorrect ? 2 : 1.5),
        ),
        boxShadow: hasFocus || isCorrect
            ? [
                BoxShadow(
                  color: isCorrect
                      ? Colors.green.withAlpha(153)
                      : AppColors.primary.withAlpha(102),
                  blurRadius: isCorrect ? 16 : 12,
                  spreadRadius: isCorrect ? 2 : 0,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Focus(
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.backspace) {
              if (controller.text.isEmpty) {
                widget.onMoveToPreviousAndClear();
                return KeyEventResult.handled;
              } else {
                controller.clear();
                return KeyEventResult.handled;
              }
            }
          }
          return KeyEventResult.ignored;
        },
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textAlign: TextAlign.center,
          maxLength: 1,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
            letterSpacing: 0.5,
          ),
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              widget.onMoveToNext();
            }
          },
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              widget.onMoveToNext();
            }
          },
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
          ],
        ),
      ),
    );
  }
}
