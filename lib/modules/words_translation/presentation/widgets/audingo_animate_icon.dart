import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';

class AudingoLogoAnimation extends StatefulWidget {
  const AudingoLogoAnimation({
    super.key,
    this.onTap,
    this.onLongPress,
    this.word,
    this.speechRate,
    this.isLongPress,
  });

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final String? word;
  final double? speechRate;
  final bool? isLongPress;

  @override
  AudingoLogoAnimationState createState() => AudingoLogoAnimationState();
}

class AudingoLogoAnimationState extends State<AudingoLogoAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fillAnimation;
  late Animation<double> _scaleAnimation;

  Duration _calculateAnimationDuration() {
    // Base duration calculation
    double baseDuration = 600.0;

    // For long press, use a fixed slower rate (0.3)
    double effectiveSpeechRate = widget.speechRate ?? 0.5;
    if (widget.isLongPress == true) {
      effectiveSpeechRate = 0.3; // Slower but not extremely slow for long press
    }

    // Adjust based on effective speech rate (faster speech = shorter animation)
    baseDuration = baseDuration / effectiveSpeechRate;

    // Adjust based on word length
    if (widget.word != null) {
      final wordLength = widget.word!.length;
      final wordFactor = wordLength * 30;
      baseDuration += wordFactor;
    }

    // Clamp between 300ms and 3000ms (reasonable max for long press)
    return Duration(milliseconds: baseDuration.clamp(300, 3000).round());
  }

  void _initializeAnimations() {
    // Fill animation - fills from bottom to top
    _fillAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Scale animation - slight scale up and down
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _calculateAnimationDuration(),
    );
    _initializeAnimations();

    // Add listener to handle animation completion
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Reset to original state after animation completes
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted) {
            _controller.reset();
          }
        });
      }
    });
  }

  @override
  void didUpdateWidget(AudingoLogoAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update duration when relevant properties change
    if (oldWidget.word != widget.word ||
        oldWidget.speechRate != widget.speechRate ||
        oldWidget.isLongPress != widget.isLongPress) {
      _controller.duration = _calculateAnimationDuration();
      _initializeAnimations();
    }

    // Restart animation when speech rate changes (repeated taps)
    if (oldWidget.speechRate != widget.speechRate) {
      _controller.reset();
      _controller.forward();
    }

    // Restart animation when long press state changes
    if (oldWidget.isLongPress != widget.isLongPress) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Play animation on tap
        _controller.forward();
        // Call the provided callback if available
        widget.onTap?.call();
      },
      onLongPress: () {
        // Play animation on long press
        _controller.forward();
        // Call the provided long press callback if available
        widget.onLongPress?.call();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Base logo (original color)
                SvgAsset(
                  ImagePaths.icLogo,
                  iconSize: 36,
                  color: Theme.of(context).iconTheme.color,
                ),
                // Animated fill (primary color)
                ClipRect(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    heightFactor: _fillAnimation.value,
                    child: SvgAsset(
                      ImagePaths.icLogo,
                      iconSize: 36,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
