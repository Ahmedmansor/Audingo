import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/modules/listen/domain/models/subtitle.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';
import 'translation_bubble_painter.dart';

class TranslationButton extends StatefulWidget {
  final Subtitle subtitle;
  final ListenCubit cubit;

  const TranslationButton({
    super.key,
    required this.subtitle,
    required this.cubit,
  });

  @override
  State<TranslationButton> createState() => _TranslationButtonState();

  // Static method to hide all active translations (called on scroll)
  static void hideAllTranslations() {
    _TranslationButtonState.hideAllTranslations();
  }
}

class _TranslationButtonState extends State<TranslationButton>
    with TickerProviderStateMixin {
  bool _isTranslating = false;
  String? _translation;
  OverlayEntry? _overlayEntry;
  final GlobalKey _buttonKey = GlobalKey();
  late AnimationController _bubbleAnimationController;
  late AnimationController _iconAnimationController;
  late Animation<double> _bubbleFadeAnimation;
  late Animation<double> _bubbleScaleAnimation;
  late Animation<Color?> _iconColorAnimation;

  // Static reference to hide all active translations
  static final Set<_TranslationButtonState> _activeStates = {};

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
      end: AppColors.primary,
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

  // Static method to hide all active translations (called on scroll)
  static void hideAllTranslations() {
    for (final state in _activeStates.toList()) {
      // Check if state is still mounted before calling
      if (state.mounted) {
        state._hideTranslation();
      }
    }
  }

  void _showTranslation(String translation) {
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
        // We want the arrow to point to the center of the translation icon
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
              _hideTranslation();
            }
            return false;
          },
          child: Stack(
            children: [
              // Tap detector to hide translation on tap anywhere
              Positioned.fill(
                child: GestureDetector(
                  onTap: _hideTranslation,
                  child: Container(color: Colors.transparent),
                ),
              ),
              // Translation bubble with animation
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
                                painter: TranslationBubblePainter(),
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
                                  child: Text(
                                    translation,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.right,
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

  void _hideTranslation() {
    // Animate bubble out, then remove
    _bubbleAnimationController.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      setState(() {
        _translation = null;
      });
      // Animate icon color back to grey
      _iconAnimationController.reverse();
    });
  }

  Future<void> _translate() async {
    if (_isTranslating) return;
    if (widget.subtitle.arabicTranslation == null || widget.subtitle.arabicTranslation!.isEmpty) {
      return;
    }

    setState(() {
      _isTranslating = true;
    });

    // Pause audio
    if (widget.cubit.state.isPlaying) {
      await widget.cubit.togglePlayPause();
    }

    try {
      final translation = widget.subtitle.arabicTranslation!;

      setState(() {
        _translation = translation;
      });

      // Animate icon color to primary
      _iconAnimationController.forward();

      _showTranslation(translation);
    } catch (e) {
      // Handle error
    } finally {
      setState(() {
        _isTranslating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _translation != null ? _hideTranslation : _translate,
      child: Container(
        key: _buttonKey,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
        ),
        child: AnimatedBuilder(
          animation: _iconColorAnimation,
          builder: (context, child) {
            return SvgAsset(
              ImagePaths.icTranslateOne,
              color: _translation != null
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
