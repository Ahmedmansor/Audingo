import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/resources/dimensions.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class CustomQuizButton extends StatelessWidget {
  const CustomQuizButton({
    super.key,
    required this.text,
    this.icon,
    required this.onTap,
    this.color = AppColors.primary,
    this.height = Dimensions.dp48,
    this.textColor = AppColors.white,
    this.widthOfTheBorder = 0,
    this.innerBorderRadius,
    this.fontSize = 14,
    this.textAlign = TextAlign.center,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(0),
    ),
  });
  final String? text;
  final String? icon;
  final GestureTapCallback? onTap;
  final Color? color;
  final double? height;
  final Color? textColor;
  final BorderRadius? innerBorderRadius;
  final double? widthOfTheBorder;
  final double? fontSize;
  final TextAlign textAlign;
  final BorderRadiusGeometry borderRadius;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: innerBorderRadius,
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: Border.all(
            color: AppColors.primary,
            width: widthOfTheBorder!,
          ),
          color: color,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              SvgAsset(
                icon!,
                iconSize: 24,
                color: AppColors.primary,
              ),
              Gaps.dp10,
            ],
            Text(
              text!,
              style: TextStyle(color: textColor, fontSize: fontSize),
              textAlign: textAlign,
            ),
          ],
        ),
      ),
    );
  }
}
