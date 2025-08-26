import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:audingo/app/theme/app_fonts.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';

class AudingoTextLogo extends StatelessWidget {
  static const _iconSize = 74.0;
  final Color color;
  final double? iconSize;

  const AudingoTextLogo({
    super.key,
    this.color = AppColors.white,
    this.iconSize = _iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          ImagePaths.icLogo,
          width: iconSize,
          height: iconSize,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
        Gaps.dp8,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              Localization.keys.appTitle,
              style: context.textTheme.displayLarge?.copyWith(
                fontFamily: AppFonts.daggerSquare,
                color: color,
                height: 0.8,
              ),
            ),
            Text(
              Localization.keys.appSubtitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFamily: AppFonts.daggerSquare,
                    color: color,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
