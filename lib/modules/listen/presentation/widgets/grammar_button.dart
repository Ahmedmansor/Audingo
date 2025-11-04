import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'grammar_bubble_painter.dart';

class GrammarButton extends StatefulWidget {
  final Subtitle subtitle;
  final ListenCubit cubit;

  const GrammarButton({
    super.key,
    required this.subtitle,
    required this.cubit,
  });

  @override
  State<GrammarButton> createState() => _GrammarButtonState();

  // Static method to hide all active grammar notes (called on scroll)
  static void hideAllGrammarNotes() {
    _GrammarButtonState.hideAllGrammarNotes();
  }
}

class _GrammarButtonState extends State<GrammarButton>
    with TickerProviderStateMixin {
  bool _isShowing = false;
  String? _grammarNote;
  OverlayEntry? _overlayEntry;
  final GlobalKey _buttonKey = GlobalKey();
  late AnimationController _bubbleAnimationController;
  late AnimationController _iconAnimationController;
  late Animation<double> _bubbleFadeAnimation;
  late Animation<double> _bubbleScaleAnimation;
  late Animation<Color?> _iconColorAnimation;

  // Static reference to hide all active grammar notes
  static final Set<_GrammarButtonState> _activeStates = {};

  @override
  void initState() {
    super.initState();
    _activeStates.add(this);

    // Initialize bubble animation controller
    _bubbleAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      reverseDuration: const Duration(milliseconds: 200),
    );

    _bubbleFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bubbleAnimationController,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn,
      ),
    );

    _bubbleScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _bubbleAnimationController,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInBack,
      ),
    );

    // Initialize icon color animation controller
    _iconAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _iconColorAnimation = ColorTween(
      begin: Colors.grey,
      end: AppColors.mutedPurpleLavender,
    ).animate(
      CurvedAnimation(
        parent: _iconAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _bubbleAnimationController.dispose();
    _iconAnimationController.dispose();
    _activeStates.remove(this);
    super.dispose();
  }

  // Static method to hide all active grammar notes (called on scroll)
  static void hideAllGrammarNotes() {
    for (final state in _activeStates.toList()) {
      // Check if state is still mounted before calling
      if (state.mounted) {
        state._hideGrammarNote();
      }
    }
  }

  void _showGrammarNote(String grammarNote) {
    _overlayEntry?.remove();

    final RenderBox? renderBox =
        _buttonKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset.zero);
    final BuildContext? context = _buttonKey.currentContext;
    if (context == null) return;

    // Start bubble animation
    _bubbleAnimationController.forward();

    _overlayEntry = OverlayEntry(
      builder: (overlayContext) {
        final screenSize = MediaQuery.of(overlayContext).size;
        final screenWidth = screenSize.width;
        final horizontalPadding = 16.0;
        final maxWidth = screenWidth - (horizontalPadding * 2);

        // Calculate bubble position - always align from right edge
        // The bubble should always start from the right, with arrow pointing to icon
        final buttonSize = renderBox.size;
        final buttonCenterX = position.dx + buttonSize.width / 2;

        // The arrow is 40px from the right edge of the bubble
        // We want the arrow to point to the center of the grammar icon
        // Strategy: Position bubble from right edge, adjust so arrow points to button center
        // bubbleRightEdge - 40 = buttonCenterX
        // bubbleRightEdge = buttonCenterX + 40

        // Start with bubble right edge aligned to screen right (with padding)
        final preferredBubbleRightEdge = screenWidth - horizontalPadding;

        // Calculate where arrow would be with preferred position
        final preferredArrowPosition = preferredBubbleRightEdge - 40;

        // Calculate offset needed to align arrow with button center
        final arrowOffset = buttonCenterX - preferredArrowPosition;

        // Adjust bubble right edge to align arrow with button center
        final adjustedBubbleRightEdge = preferredBubbleRightEdge + arrowOffset;

        // Ensure bubble doesn't go off screen on left side
        // Minimum right position ensures bubble width doesn't exceed maxWidth
        final minBubbleRight = horizontalPadding; // Minimum left padding
        final maxBubbleRight =
            screenWidth - horizontalPadding; // Maximum right padding

        // Clamp bubble right edge to stay within screen bounds
        final finalBubbleRightEdge = adjustedBubbleRightEdge.clamp(
          minBubbleRight,
          maxBubbleRight,
        );

        // Calculate bubble right position (for Positioned widget)
        final bubbleRight = screenWidth - finalBubbleRightEdge;

        // Small gap between bubble and icon
        final verticalGap = 12.0;
        final arrowHeight = 12.0;
        final estimatedBubbleHeight = 20.0;
        final requiredVerticalSpace =
            estimatedBubbleHeight + verticalGap + arrowHeight;

        // Check if there's enough space above the icon
        final spaceAbove = position.dy;

        // Position bubble above icon with small gap, always above if possible
        final bubbleTop = spaceAbove > requiredVerticalSpace
            ? position.dy - requiredVerticalSpace
            : (position.dy - requiredVerticalSpace).clamp(
                horizontalPadding, position.dy - 8); // Small minimum gap of 8px

        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification ||
                notification is ScrollStartNotification) {
              _hideGrammarNote();
            }
            return false;
          },
          child: Stack(
            children: [
              // Tap detector to hide grammar note on tap anywhere
              Positioned.fill(
                child: GestureDetector(
                  onTap: _hideGrammarNote,
                  child: Container(color: Colors.transparent),
                ),
              ),
              // Grammar bubble with animation
              Positioned(
                right: bubbleRight,
                top: bubbleTop,
                child: AnimatedBuilder(
                  animation: _bubbleAnimationController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _bubbleFadeAnimation.value,
                      child: Transform.scale(
                        scale: _bubbleScaleAnimation.value,
                        child: Material(
                          color: Colors.transparent,
                          elevation: 4,
                          child: GestureDetector(
                            onTap: () {}, // Prevent tap from propagating
                            child: IntrinsicWidth(
                              child: CustomPaint(
                                painter: GrammarBubblePainter(),
                                child: Container(
                                  constraints:
                                      BoxConstraints(maxWidth: maxWidth),
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    12,
                                    12,
                                    24, // Extra bottom padding for arrow space
                                  ),
                                  decoration: const BoxDecoration(
                                    color: Colors.transparent,
                                  ),
                                  child: Directionality(
                                    textDirection: TextDirection.rtl,
                                    child: _buildBulletPoints(grammarNote),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  Widget _buildBulletPoints(String text) {
    // Split by periods and filter out empty strings
    final sentences = text
        .split('.')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    if (sentences.isEmpty) {
      return Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
        textAlign: TextAlign.right,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: sentences.map((sentence) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: TextDirection.rtl,
            children: [
              // Bullet point
              Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 2.0),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Text
              Expanded(
                child: Text(
                  sentence.trim(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _hideGrammarNote() {
    // Animate bubble out, then remove
    _bubbleAnimationController.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      setState(() {
        _grammarNote = null;
      });
      // Animate icon color back to grey
      _iconAnimationController.reverse();
    });
  }

  Future<void> _showGrammar() async {
    if (_isShowing) return;
    if (widget.subtitle.grammarNote == null ||
        widget.subtitle.grammarNote!.isEmpty) {
      return;
    }

    setState(() {
      _isShowing = true;
    });

    // Pause audio
    if (widget.cubit.state.isPlaying) {
      await widget.cubit.togglePlayPause();
    }

    try {
      final grammarNote = widget.subtitle.grammarNote!;

      setState(() {
        _grammarNote = grammarNote;
      });

      // Animate icon color to mutedPurpleLavender
      _iconAnimationController.forward();

      _showGrammarNote(grammarNote);
    } catch (e) {
      // Handle error
    } finally {
      setState(() {
        _isShowing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _grammarNote != null ? _hideGrammarNote : _showGrammar,
      child: Container(
        key: _buttonKey,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
        ),
        child: AnimatedBuilder(
          animation: _iconColorAnimation,
          builder: (context, child) {
            return SvgAsset(
              ImagePaths.icGrammar,
              color: _grammarNote != null
                  ? _iconColorAnimation.value
                  : Colors.grey,
              iconSize: 20,
            );
          },
        ),
      ),
    );
  }
}
