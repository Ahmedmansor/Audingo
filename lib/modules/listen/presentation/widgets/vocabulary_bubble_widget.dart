import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/listen/domain/models/vocabulary.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/modules/listen/presentation/widgets/vocabulary_bubble_painter.dart';
import 'package:audingo/modules/words_translation/presentation/widgets/audingo_animate_icon.dart';
import 'package:audingo/modules/settings/presentation/cubit/settings_cubit.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class VocabularyBubbleWidget extends StatefulWidget {
  final Vocabulary vocabulary;
  final GlobalKey wordKey;
  final ListenCubit cubit;
  final VoidCallback? onDismiss;

  const VocabularyBubbleWidget({
    super.key,
    required this.vocabulary,
    required this.wordKey,
    required this.cubit,
    this.onDismiss,
  });

  // Static method to hide all active vocabulary bubbles (called on scroll)
  static void hideAllVocabularyBubbles() {
    _VocabularyBubbleWidgetState.hideAllVocabularyBubbles();
  }

  @override
  State<VocabularyBubbleWidget> createState() => _VocabularyBubbleWidgetState();
}

class _VocabularyBubbleWidgetState extends State<VocabularyBubbleWidget>
    with TickerProviderStateMixin {
  OverlayEntry? _overlayEntry;
  late AnimationController _bubbleAnimationController;
  late Animation<double> _bubbleFadeAnimation;
  late Animation<double> _bubbleScaleAnimation;

  // Static reference to hide all active vocabulary bubbles
  static final Set<_VocabularyBubbleWidgetState> _activeStates = {};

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

    // Show bubble immediately when widget is created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showVocabularyBubble();
      // Pronounce the word when bubble opens
      _pronounceWord();
    });
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _bubbleAnimationController.dispose();
    _activeStates.remove(this);
    super.dispose();
  }

  // Static method to hide all active vocabulary bubbles (called on scroll)
  static void hideAllVocabularyBubbles() {
    for (final state in _activeStates.toList()) {
      // Check if state is still mounted before calling
      if (state.mounted) {
        // Call the hide method which will trigger onDismiss callback
        state._hideVocabularyBubble();
      }
    }
  }

  void _pronounceWord() {
    try {
      final settingsCubit = SettingsCubit.get(context);
      settingsCubit.speak(widget.vocabulary.word);
    } catch (e) {
      // Handle error silently
    }
  }

  void _showVocabularyBubble() {
    _overlayEntry?.remove();

    final RenderBox? renderBox =
        widget.wordKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset.zero);
    final BuildContext? context = widget.wordKey.currentContext;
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

        // Get word position and size
        final wordSize = renderBox.size;
        final wordCenterX = position.dx + wordSize.width / 2;
        final wordTop = position.dy;
        final wordBottom = position.dy + wordSize.height;

        // Calculate bubble dimensions - constrain to 60% of screen width
        final maxBubbleWidth = (screenWidth * 0.6).clamp(
          200.0, // Minimum width
          screenWidth - (horizontalPadding * 2), // Maximum width
        );
        final estimatedBubbleWidth = maxBubbleWidth;

        // Arrow should point to word center
        final arrowX =
            40.0; // Distance from right edge of bubble to arrow center
        final arrowSize = 12.0;

        // Calculate bubble right edge position
        // We want: bubbleRightEdge - arrowX = wordCenterX
        // So: bubbleRightEdge = wordCenterX + arrowX
        final desiredBubbleRightEdge = wordCenterX + arrowX;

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
        final spaceAbove = wordTop;
        final spaceBelow = screenHeight - wordBottom;

        double bubbleTop;
        bool arrowPointsDown = false;

        if (spaceAbove >= requiredVerticalSpace) {
          // Position above word
          bubbleTop = wordTop - requiredVerticalSpace;
        } else if (spaceBelow >= requiredVerticalSpace) {
          // Position below word
          bubbleTop = wordBottom + verticalGap + arrowHeight;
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

        // Arrow position will be calculated in LayoutBuilder based on actual bubble size

        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification ||
                notification is ScrollStartNotification) {
              _hideVocabularyBubble();
            }
            return false;
          },
          child: Stack(
            children: [
              // Tap detector to hide vocabulary bubble on tap anywhere
              Positioned.fill(
                child: GestureDetector(
                  onTap: _hideVocabularyBubble,
                  child: Container(color: Colors.transparent),
                ),
              ),
              // Vocabulary bubble with animation
              Positioned(
                right: bubbleRight,
                top: bubbleTop,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Recalculate arrow position to ensure it points to word center
                    // Calculate distance from bubble right edge to word center
                    final bubbleRightEdge = screenWidth - bubbleRight;
                    final distanceFromRightEdge = bubbleRightEdge - wordCenterX;

                    // Ensure arrow position is from right edge
                    // Clamp arrow position to stay within bubble bounds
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
                                    painter: VocabularyBubblePainter(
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
                                      child: _buildVocabularyContent(),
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

  Widget _buildVocabularyContent() {
    final settingsCubit = SettingsCubit.get(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: ConstrainedBox(
          constraints: const BoxConstraints(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Word and pronunciation row
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Word
                  Expanded(
                    child: Text(
                      widget.vocabulary.word,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                  // Pronunciation icon
                  AudingoLogoAnimation(
                    word: widget.vocabulary.word,
                    speechRate: settingsCubit.state.speechRate,
                    onTap: () {
                      settingsCubit.speak(widget.vocabulary.word);
                    },
                  ),
                ],
              ),
              Gaps.dp8,
              // Arabic translation
              Text(
                widget.vocabulary.arabic,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                softWrap: true,
                maxLines: null, // Allow multiple lines
              ),
              Gaps.dp8,
              // Pronunciation
              Text(
                widget.vocabulary.pronunciation,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
                softWrap: true,
                maxLines: null, // Allow multiple lines
              ),
              // Examples if they exist
              if (widget.vocabulary.examples != null &&
                  widget.vocabulary.examples!.isNotEmpty) ...[
                Gaps.dp12,
                Text(
                  Localization.keys.examples,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Gaps.dp8,
                ...widget.vocabulary.examples!.map((example) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Bullet point
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0, top: 2.0),
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        // Example text
                        Expanded(
                          child: Text(
                            example,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 13,
                            ),
                            softWrap: true,
                            maxLines: null, // Allow multiple lines
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _hideVocabularyBubble() {
    // Animate bubble out, then remove
    _bubbleAnimationController.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      // Notify parent to reset state
      widget.onDismiss?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    // This widget is placed offstage in the widget tree
    // It manages its own overlay
    return const SizedBox.shrink();
  }
}
