import 'package:audingo/common/widgets/divider_line.dart';
import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/gaps.dart';

class CustomRadioListTile extends StatelessWidget {
  const CustomRadioListTile({
    super.key,
    required this.title,
    required this.groupValue,
    this.onChanged,
  });

  final String title;
  final String groupValue;
  final void Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    final isSelected = groupValue == title;
    return Column(
      children: [
        Row(
          children: [
            Text(
              title,
              style: context.textTheme.labelLarge,
            ),
            const Spacer(),
            SizedBox(
              width: 20,
              height: 20,
              child: Radio<String>(
                value: title,
                groupValue: groupValue,
                onChanged: onChanged,
                fillColor: WidgetStatePropertyAll(
                  isSelected ? AppColors.primary : AppColors.checkBoxOutline,
                ),
                activeColor: AppColors.primary,
              ),
            ),
          ],
        ),
        const DividerLine(
          height: 18,
        ),
        Gaps.dp16,
      ],
    );
  }
}
