import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/dimensions.dart';
import 'package:audingo/resources/gaps.dart';

class CustomGeneralButton extends StatelessWidget {
  const CustomGeneralButton({
    super.key,
    this.color = AppColors.primary,
    this.textColor = AppColors.white,
    this.hasBorder = false,
    required this.title,
    this.onPressed,
    this.height = Dimensions.dp48,
    this.borderRadius = Dimensions.dp64,
    this.icon,
    this.minWidth = double.infinity,
    this.borderColor = AppColors.primary,
    this.iconColor = AppColors.black,
  });

  final String title;
  final Color? color;
  final Color? textColor;
  final Color? iconColor;
  final Color? borderColor;
  final bool? hasBorder;
  final void Function()? onPressed;
  final double? height;
  final double? borderRadius;
  final String? icon;
  final double? minWidth;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: minWidth,
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          color: onPressed == null
              ? AppColors.primary.withValues(alpha: 0.3)
              : color,
          borderRadius: BorderRadius.circular(borderRadius!),
          border: hasBorder! ? Border.all(color: borderColor!, width: 1) : null,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                      AppColors.primary, BlendMode.srcIn),
                  child: SvgAsset(
                    icon!,
                  ),
                ),
                Gaps.dp10,
              ],
              Text(
                title,
                style: context.textTheme.titleSmall!
                    .copyWith(color: textColor, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
