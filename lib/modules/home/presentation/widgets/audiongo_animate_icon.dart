import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';

class AudingoLogoAnimation extends StatefulWidget {
  const AudingoLogoAnimation({super.key});

  @override
  _AudingoLogoAnimationState createState() => _AudingoLogoAnimationState();
}

class _AudingoLogoAnimationState extends State<AudingoLogoAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _barAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _barAnimation = Tween<double>(begin: 3, end: 18).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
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
        // Play audio animation on tap
        _controller.forward().then((_) {
          _controller.reverse();
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          SvgAsset(
            ImagePaths.icLogo,
            iconSize: 30,
          ),
          Positioned(
            right: 0,
            child: AnimatedBuilder(
              animation: _barAnimation,
              builder: (context, child) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // First audio bar (taller)
                    Container(
                      width: 3,
                      height: _barAnimation.value,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Gaps.dp2,
                    // Second audio bar (shorter)

                    Container(
                      width: 2,
                      height: _barAnimation.value * 0.8,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
