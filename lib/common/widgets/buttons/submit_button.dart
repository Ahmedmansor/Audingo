import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/app/theme/app_fonts.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/dimensions.dart';

class SubmitButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String text;
  final double borderRadius;
  const SubmitButton({
    super.key,
    required this.onTap,
    required this.text,
    this.borderRadius = Dimensions.dp48,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        padding: const EdgeInsets.symmetric(
          vertical: Dimensions.dp14,
          horizontal: Dimensions.dp24,
        ),
        decoration: BoxDecoration(
          color: isEnabled ? AppColors.primary : AppColors.disabledBorder,
          // border: Border.all(color: AppColors.outline),
          borderRadius: BorderRadius.all(
            Radius.circular(borderRadius),
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.onPrimary,
                  fontFamily: AppFonts.inter,
                  fontWeight: FontWeight.bold,
                  fontSize: context.textTheme.titleMedium?.fontSize,
                ),
          ),
        ),
      ),
    );
  }
}
