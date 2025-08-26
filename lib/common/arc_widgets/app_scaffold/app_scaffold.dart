import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:audingo/core/extension/bold_text_style.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:audingo/resources/keys_manager.dart';

class AppScaffold extends Scaffold {
  AppScaffold({
    super.key,
    Widget? body,
    bool showBackgroundImage = true,
    AppBar? appBar,
    SliverAppBar? sliverAppBar,
    String? title,
    super.floatingActionButton,
    super.floatingActionButtonLocation,
    super.floatingActionButtonAnimator,
    super.persistentFooterButtons,
    super.persistentFooterAlignment = AlignmentDirectional.centerEnd,
    super.drawer,
    super.onDrawerChanged,
    super.endDrawer,
    super.onEndDrawerChanged,
    super.bottomNavigationBar,
    super.bottomSheet,
    super.backgroundColor,
    super.resizeToAvoidBottomInset = true,
    super.primary = true,
    super.drawerDragStartBehavior = DragStartBehavior.start,
    super.extendBody = false,
    super.extendBodyBehindAppBar = false,
    super.drawerScrimColor,
    super.drawerEdgeDragWidth,
    super.drawerEnableOpenDragGesture = true,
    super.endDrawerEnableOpenDragGesture = true,
    super.restorationId,
  })  : assert(appBar == null || sliverAppBar == null,
            "APP SCAFFOLD ERROR, please make sure to use either the appBar or sliverAppBar"),
        super(
          appBar: appBar,
          body: Container(
            decoration: showBackgroundImage
                ? const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(ImagePaths.background),
                        fit: BoxFit.cover))
                : null,
            child: sliverAppBar != null
                ? NestedScrollView(
                    headerSliverBuilder: (_, __) => [
                      sliverAppBar,
                    ],
                    body: body!,
                  )
                : title != null
                    ? SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Text(
                                  title,
                                  style: KeysManager.context()
                                      ?.textTheme
                                      .headlineMedium
                                      .bold,
                                ),
                              ),
                              body ?? const SizedBox.shrink()
                            ],
                          ),
                        ),
                      )
                    : body,
          ),
        );
}
