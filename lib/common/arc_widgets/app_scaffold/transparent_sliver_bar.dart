import 'package:flutter/material.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/keys_manager.dart';

import 'scaffold_back_button.dart';

class TransparentSliverBar extends SliverAppBar {
  static const _maxHeight = 130.0;
  static const _minHeight = 80.0;

  TransparentSliverBar({
    super.key,
    Widget? leading,
    bool automaticallyImplyLeading = true,
    super.title,
    super.actions,
    Widget? flexibleSpace,
    super.bottom,
    super.elevation = 0,
    super.scrolledUnderElevation = 0,
    super.shadowColor,
    super.surfaceTintColor,
    super.forceElevated = false,
    Color backgroundColor = Colors.transparent,
    super.foregroundColor,
    super.iconTheme,
    super.actionsIconTheme,
    super.primary = true,
    super.centerTitle = true,
    super.excludeHeaderSemantics = false,
    super.titleSpacing,
    super.collapsedHeight = kToolbarHeight,
    super.expandedHeight = _maxHeight,
    super.floating,
    super.pinned = true,
    super.snap,
    super.stretch = true,
    super.stretchTriggerOffset = 100.0,
    super.onStretchTrigger,
    super.shape,
    super.toolbarHeight = kToolbarHeight,
    super.leadingWidth = 100,
    super.toolbarTextStyle,
    super.titleTextStyle,
    super.systemOverlayStyle,
    super.forceMaterialTransparency = false,
    super.clipBehavior,
    VoidCallback? backButtonCallBack,
    required String titleText,
  }) : super(
            backgroundColor: Colors.transparent,
            leading: leading ??
                (automaticallyImplyLeading
                    ? Semantics(
                        label: "Sanlam_back_button",
                        child: Padding(
                            padding: const EdgeInsets.only(left: 14),
                            child: ScaffoldBackButton(
                              onPressed: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                backButtonCallBack?.call();
                              },
                            )),
                      )
                    : null),
            flexibleSpace: flexibleSpace ??
                LayoutBuilder(builder: (context, constraints) {
                  var top = constraints.biggest.height;
                  return AnimatedContainer(
                    color: backgroundColor.withValues(
                        alpha: top > _minHeight ? 0 : 1),
                    duration: const Duration(milliseconds: 200),
                    child: FlexibleSpaceBar(
                      expandedTitleScale: 1.25,
                      titlePadding: const EdgeInsets.only(
                          left: 16, right: 16, bottom: 12),
                      title: Text(
                        titleText,
                        textAlign: TextAlign.center,
                        style: KeysManager.context()
                            ?.textTheme
                            .headlineSmall
                            ?.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      centerTitle: centerTitle,
                    ),
                  );
                }));
}
