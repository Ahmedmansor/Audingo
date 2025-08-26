import 'package:flutter/material.dart';
import 'package:audingo/core/extension/bold_text_style.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/keys_manager.dart';

import 'scaffold_back_button.dart';

class TitleBar extends AppBar {
  TitleBar({
    super.key,
    Widget? leading,
    super.automaticallyImplyLeading = false,
    Widget? title,
    String? titleText,
    super.actions,
    super.flexibleSpace,
    super.bottom,
    super.elevation = 0,
    super.scrolledUnderElevation = 0,
    super.notificationPredicate = defaultScrollNotificationPredicate,
    super.shadowColor,
    super.surfaceTintColor,
    super.shape,
    super.backgroundColor = Colors.transparent,
    super.foregroundColor,
    super.iconTheme,
    super.actionsIconTheme,
    super.primary = true,
    super.centerTitle = true,
    super.excludeHeaderSemantics = false,
    super.titleSpacing,
    super.toolbarOpacity = 1.0,
    super.bottomOpacity = 1.0,
    super.toolbarHeight,
    super.leadingWidth = 100,
    super.toolbarTextStyle,
    super.titleTextStyle,
    super.systemOverlayStyle,
    super.forceMaterialTransparency = false,
    super.clipBehavior,
    VoidCallback? backButtonCallBack,
  }) : super(
          title: title ??
              (titleText != null
                  ? Text(
                      titleText,
                      style:
                          KeysManager.context()?.textTheme.headlineMedium!.bold,
                    )
                  : null),
          leading: automaticallyImplyLeading && leading == null
              ? Semantics(
                  label: "screen_back_button",
                  child: Padding(
                    padding: const EdgeInsets.only(left: 14),
                    child: ScaffoldBackButton(
                      onPressed: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        backButtonCallBack?.call();
                      },
                    ),
                  ),
                )
              : leading,
        );
}
