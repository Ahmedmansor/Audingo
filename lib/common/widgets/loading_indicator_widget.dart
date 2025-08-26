import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:loading_indicator/loading_indicator.dart';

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
    return SizedBox(
      height: 40,
      child: LoadingIndicator(
        indicatorType: Indicator.lineScalePulseOut,
        colors: [color],
        backgroundColor: backgroundColor,
      ),
    );
  }
}
