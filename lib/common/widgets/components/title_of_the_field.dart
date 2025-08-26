import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';

class TitleOfTheField extends StatelessWidget {
  const TitleOfTheField({
    super.key,
    required this.name,
    this.isRequired = true,
    this.isActive = true,
  });
  final String name;
  final bool isRequired;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: name,
        style:
            context.textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w400,
                color: isActive ? AppColors.black : AppColors.slateGray),
        children: [
          if (isRequired && isActive) ...[
            const TextSpan(
              text: '*',
              style: TextStyle(color: AppColors.primary),
            ),
          ]
        ],
      ),
    );
  }
}
