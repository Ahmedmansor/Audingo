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
    _initializeAnimations();
  }

  void _initializeAnimations() {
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
      begin: AppColors.mediumGray,
      end: AppColors.mutedPurpleLavenderDarker,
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
        final screenHeight = screenSize.height;
        final horizontalPadding = 16.0;
        final verticalPadding = 16.0;

        // Get icon position and size
        final iconSize = renderBox.size;
        final iconCenterX = position.dx + iconSize.width / 2;
        final iconTop = position.dy;
        final iconBottom = position.dy + iconSize.height;

        // Calculate bubble dimensions - constrain to 60% of screen width
        final maxBubbleWidth = (screenWidth * 0.6).clamp(
          200.0, // Minimum width
          screenWidth - (horizontalPadding * 2), // Maximum width
        );
        final estimatedBubbleWidth = maxBubbleWidth;

        // Arrow should point to icon center
        final arrowX =
            40.0; // Distance from right edge of bubble to arrow center
        final arrowSize = 12.0;

        // Calculate bubble right edge position
        // We want: bubbleRightEdge - arrowX = iconCenterX
        // So: bubbleRightEdge = iconCenterX + arrowX
        final desiredBubbleRightEdge = iconCenterX + arrowX;

        // Ensure bubble doesn't overflow screen
        final minBubbleRightEdge = horizontalPadding;
        final maxBubbleRightEdge = screenWidth - horizontalPadding;

        // Calculate actual bubble right edge (clamped)
        double finalBubbleRightEdge;

        if (desiredBubbleRightEdge > maxBubbleRightEdge) {
          // Bubble would overflow on right, clamp to right edge
          finalBubbleRightEdge = maxBubbleRightEdge;
        } else if (desiredBubbleRightEdge <
            minBubbleRightEdge + estimatedBubbleWidth) {
          // Bubble would overflow on left, position from left edge
          finalBubbleRightEdge = minBubbleRightEdge + estimatedBubbleWidth;
          finalBubbleRightEdge = finalBubbleRightEdge.clamp(
            minBubbleRightEdge + estimatedBubbleWidth,
            maxBubbleRightEdge,
          );
        } else {
          // Bubble fits perfectly
          finalBubbleRightEdge = desiredBubbleRightEdge;
        }

        // Calculate bubble right position (for Positioned widget)
        final bubbleRight = screenWidth - finalBubbleRightEdge;

        // Vertical positioning
        final verticalGap = 12.0;
        final arrowHeight = 12.0;
        final estimatedBubbleHeight =
            200.0; // Will be measured, use generous estimate
        final requiredVerticalSpace =
            estimatedBubbleHeight + verticalGap + arrowHeight;

        // Check space above and below
        final spaceAbove = iconTop;
        final spaceBelow = screenHeight - iconBottom;

        double bubbleTop;
        bool arrowPointsDown = false;

        if (spaceAbove >= requiredVerticalSpace) {
          // Position above icon
          bubbleTop = iconTop - requiredVerticalSpace;
        } else if (spaceBelow >= requiredVerticalSpace) {
          // Position below icon
          bubbleTop = iconBottom + verticalGap + arrowHeight;
          arrowPointsDown = true;
        } else {
          // Not enough space either side, use available space
          if (spaceAbove > spaceBelow) {
            bubbleTop = verticalPadding;
          } else {
            bubbleTop = screenHeight - verticalPadding - estimatedBubbleHeight;
          }
        }

        // Ensure bubble doesn't overflow vertically
        bubbleTop = bubbleTop.clamp(
          verticalPadding,
          screenHeight - verticalPadding - estimatedBubbleHeight,
        );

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
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Recalculate icon position to ensure accuracy
                    final RenderBox? currentRenderBox =
                        _buttonKey.currentContext?.findRenderObject()
                            as RenderBox?;
                    final currentIconCenterX = currentRenderBox != null
                        ? (currentRenderBox.localToGlobal(Offset.zero).dx +
                            currentRenderBox.size.width / 2)
                        : iconCenterX;

                    // Recalculate arrow position to ensure it points to icon center
                    // Calculate where bubble right edge actually is
                    final actualBubbleRightEdge = screenWidth - bubbleRight;

                    // Calculate distance from bubble right edge to icon center
                    // This is the distance from the right edge where the arrow should be
                    // If icon is to the left of bubble right edge, this will be positive
                    final distanceFromRightEdge =
                        actualBubbleRightEdge - currentIconCenterX;

                    // Arrow should be positioned at this distance from the right edge
                    // Clamp to stay within bubble bounds (arrowSize to maxBubbleWidth - arrowSize)
                    final clampedArrowX = distanceFromRightEdge.clamp(
                      arrowSize.toDouble(),
                      (maxBubbleWidth - arrowSize).toDouble(),
                    );

                    return AnimatedBuilder(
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
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxWidth: maxBubbleWidth,
                                    maxHeight: screenHeight *
                                        0.6, // Max 60% of screen height
                                  ),
                                  child: CustomPaint(
                                    painter: GrammarBubblePainter(
                                      arrowX: clampedArrowX,
                                      arrowPointsDown: arrowPointsDown,
                                    ),
                                    child: Container(
                                      width:
                                          maxBubbleWidth, // Fixed width to ensure proper wrapping
                                      constraints: BoxConstraints(
                                        maxWidth: maxBubbleWidth,
                                        maxHeight: screenHeight * 0.6,
                                      ),
                                      padding: EdgeInsets.fromLTRB(
                                        12,
                                        arrowPointsDown ? arrowHeight + 12 : 12,
                                        12,
                                        arrowPointsDown ? 12 : arrowHeight + 12,
                                      ),
                                      decoration: const BoxDecoration(
                                        color: Colors.transparent,
                                      ),
                                      child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        child: Directionality(
                                          textDirection: TextDirection.rtl,
                                          child:
                                              _buildBulletPoints(grammarNote),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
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
          color: AppColors.white,
          fontSize: 14,
        ),
        textAlign: TextAlign.right,
        softWrap: true,
        maxLines: null, // Allow multiple lines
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
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Text
              Expanded(
                child: Text(
                  sentence.trim(),
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.right,
                  softWrap: true,
                  maxLines: null, // Allow multiple lines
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
    // Check if grammar note exists
    final hasGrammarNote = widget.subtitle.grammarNote != null &&
        widget.subtitle.grammarNote!.isNotEmpty;

    // Use AppColors for theming
    final defaultColor =
        hasGrammarNote ? AppColors.mediumGray : AppColors.black;

    return GestureDetector(
      onTap: hasGrammarNote
          ? (_grammarNote != null ? _hideGrammarNote : _showGrammar)
          : null, // Disable tap when no grammar note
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
                  : defaultColor,
              iconSize: 20,
            );
          },
        ),
      ),
    );
  }
}
