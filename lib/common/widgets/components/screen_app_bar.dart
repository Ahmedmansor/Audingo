import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/buttons/circular_back_button.dart';
import 'package:audingo/core/extension/text_theme.dart';

class ScreenAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? actions;
  final String title;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? shadowColor;
  final bool? hideBackButton;
  final bool hasElevation;
  final bool isCenterTitle;

  const ScreenAppBar(
    this.title, {
    super.key,
    this.actions,
    this.leading,
    this.backgroundColor,
    this.shadowColor,
    this.hideBackButton,
    this.hasElevation = true,
    this.isCenterTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: isCenterTitle,
      backgroundColor:
          backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      elevation: hasElevation ? 1 : 0,
      surfaceTintColor: Colors.transparent,
      shadowColor: shadowColor ?? AppColors.paleSlateGray.withAlpha(80),
      title: Text(
        title,
        style: context.textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      leading: leading ??
          (hideBackButton == true
              ? null
              : Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircularBackButton(color: AppColors.white,),
                  ],
                )),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
