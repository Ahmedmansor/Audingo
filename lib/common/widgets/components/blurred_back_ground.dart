import 'dart:ui';
import 'package:flutter/material.dart';

class BlurredBackground extends StatelessWidget {
  final double sigmaX;
  final double sigmaY;
  final Widget? child;

  const BlurredBackground({
    super.key,
    this.sigmaX = 5,
    this.sigmaY = 5,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY),
      child: child ?? Container(color: Colors.transparent),
    );
  }
}