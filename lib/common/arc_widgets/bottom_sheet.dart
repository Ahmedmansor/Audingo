import 'package:flutter/material.dart' as fl show showModalBottomSheet;
import 'package:flutter/material.dart' hide showModalBottomSheet;
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';


class BottomSheetField extends StatefulWidget {
  const BottomSheetField({
    super.key,
    this.showLabelText = false,
    this.labelText,
    required this.hintText,
    required this.items,
    this.closeButton = true,
    this.hintStyle,
    this.isDismiss = true,
    this.initialChildSize = 0.3,
    this.maxChildSize = 0.94,
    this.minChildSize = 0.1,
    this.closeButtonAction,
    this.enableDrag = true,
    this.borderColor = AppColors.subhead,
  });

  final bool showLabelText;
  final String? labelText;
  final String? hintText;
  final List<Widget> items;
  final bool closeButton;
  final TextStyle? hintStyle;
  final bool isDismiss;
  final bool enableDrag;
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final VoidCallback? closeButtonAction;
  final Color borderColor;

  @override
  State<BottomSheetField> createState() => _BottomSheetFieldState();
}

class _BottomSheetFieldState extends State<BottomSheetField> {
  @override
  Widget build(BuildContext context) {
    return widget.showLabelText
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.labelText!, style: context.textTheme.labelLarge),
              _dropDownField(),
            ],
          )
        : _dropDownField();
  }

  _dropDownField() {
    return InkWell(
      onTap: () {
        AppSheets.heightWrappedBottomSheet(
            context: context,
            items: widget.items,
            showCloseButton: widget.closeButton,
            isDismiss: widget.isDismiss,
            enableDrag: widget.enableDrag,
            closeButtonAction: widget.closeButtonAction);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: widget.borderColor),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                widget.hintText!.trim(),
                overflow: TextOverflow.ellipsis,
                style: widget.hintStyle ?? context.textTheme.labelLarge,
              ),
            ),
            Icon(Icons.arrow_drop_down,
                color: Theme.of(context).primaryColor, size: 27),
          ],
        ),
      ),
    );
  }
}

abstract class AppSheets {
  static void showModalBottomSheetList(
      {required BuildContext context,
      bool isDismiss = true,
      required List<Widget> items,
      Color backgroundColor = Colors.white,
      bool showCloseButton = true,
      bool draggableScrollableSheet = true,
      double initialChildSize = 0.3,
      double minChildSize = 0.1,
      double maxChildSize = 0.94,
      bool enableDrag = true,
      VoidCallback? closeButtonAction}) {
    fl.showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      isScrollControlled: true,
      isDismissible: isDismiss,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor,
      context: context,
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: DraggableScrollableSheet(
          initialChildSize: initialChildSize,
          minChildSize: minChildSize,
          maxChildSize: maxChildSize,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                if (showCloseButton)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          closeButtonAction?.call();
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(children: items),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static Future<void> showModalBottomSheet({
    required BuildContext context,
    bool isDismiss = true,
    required Widget child,
    Color backgroundColor = Colors.white,
    bool showCloseButton = true,
    bool draggableScrollableSheet = true,
    double initialChildSize = 0.3,
    double minChildSize = 0.1,
    double maxChildSize = 0.94,
    BoxConstraints? constraints,
    bool enableDrag = true,
    VoidCallback? closeButtonAction,
  }) {
    return fl.showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      isScrollControlled: true,
      isDismissible: isDismiss,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor,
      context: context,
      constraints: constraints,
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: DraggableScrollableSheet(
          initialChildSize: initialChildSize,
          minChildSize: minChildSize,
          maxChildSize: maxChildSize,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                if (showCloseButton)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          closeButtonAction?.call();
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                Expanded(child: child),
              ],
            );
          },
        ),
      ),
    );
  }

  static Future<void> heightWrappedBottomSheet({
    required BuildContext context,
    bool isDismiss = true,
    required List<Widget> items,
    Color backgroundColor = Colors.white,
    bool showCloseButton = true,
    bool scrollable = true,
    Widget? notScrollingView,
    bool enableDrag = true,
    VoidCallback? closeButtonAction,
    EdgeInsetsGeometry? margin,
    double radius = 25,
  }) {
    return fl.showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius),
          topRight: Radius.circular(radius),
        ),
      ),
      isScrollControlled: true,
      isDismissible: isDismiss,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor,
      context: context,
      builder: (context) => scrollable
          ? Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                margin: margin ?? const EdgeInsets.only(top: 24),
                padding: const EdgeInsets.only(top: 8),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (showCloseButton)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              iconSize: 20,
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                closeButtonAction?.call();
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      ...items
                    ],
                  ),
                ),
              ),
            )
          : notScrollingView ?? const SizedBox(),
    );
  }

  /// flexible height according to the child
  static void smallSheet(BuildContext context, Widget child) {
    fl.showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      isDismissible: true,
      backgroundColor: Colors.white,
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            height: 6,
            width: 50,
            decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(25)),
          ),
          child,
        ],
      ),
    );
  }
}
