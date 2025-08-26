import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:audingo/app/theme/app_colors.dart';

class LoadingIndicatorWidget extends StatelessWidget {
  final Color backgroundColor;
  final Color color;

  const LoadingIndicatorWidget({
    super.key,
    this.backgroundColor = AppColors.white,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      height: 80,
      width: 80,
      child: Center(
        child: Lottie.asset(
          // 'assets/animation/Swimming_loading.json',
          'assets/animation/linker_loading.json',

          width: 120,
          height: 120,
          fit: BoxFit.contain,
          repeat: true,
        ),
      ),
    );
  }
}


//add this folder in the assets
//  - assets/animation/
