import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/resources/app_paddings.dart';
import 'package:audingo/resources/dimensions.dart';

class CircularIconButton extends StatelessWidget {
  const CircularIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.size = Dimensions.dp32,
    this.backgroundColor = AppColors.gentleGrayLavender,
    this.iconColor = AppColors.black,
    this.padding = AppPadding.allSmall,
  });

  final VoidCallback onPressed;
  final String icon;
  final double size;
  final Color backgroundColor;
  final Color iconColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Padding(
            padding: padding,
            child: SvgAsset(icon, color: iconColor),
          ),
        ),
      ),
    );
  }
}
