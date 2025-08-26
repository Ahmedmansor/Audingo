import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';

class DividerLine extends StatelessWidget {
  const DividerLine(
      {super.key,
      this.thickness = 1,
      this.height = 0,
      this.color = AppColors.dividerColor});
  final double thickness;
  final double? height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: thickness,
      color: color,
      height: height,
    );
  }
}
