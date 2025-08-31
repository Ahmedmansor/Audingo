import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';


class TitleAndSeeAllBarWidget extends StatelessWidget {
  const TitleAndSeeAllBarWidget({
    super.key,
    required this.title,
    this.onTap,
  });
  final String title;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: context.textTheme.titleMedium!
              .copyWith(fontWeight: FontWeight.w700),
        ),
        if (onTap != null)
          GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                Text(
                  Localization.keys.viewAll,
                  style: context.textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.w700, color: AppColors.primary),
                ),
                Gaps.dp4,
                const Directionality(
                  textDirection: TextDirection.ltr,
                  child: Icon(
                    Icons.keyboard_arrow_right_sharp,
                    color: AppColors.primary,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
