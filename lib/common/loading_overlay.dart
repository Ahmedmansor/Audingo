import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/loading_indicator_widget.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/app_paddings.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';

class LoadingOverlay {
  static OverlayEntry? _overlayEntry;

  static void show(BuildContext context) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => const _LoadingWidget(),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const ModalBarrier(dismissible: false, color: Colors.black54),
        Center(
          child: Container(
            padding: AppPadding.all,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: AppRadius.dp16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Gaps.dp8,
                const LoadingIndicatorWidget(backgroundColor: AppColors.white),
                Gaps.dp16,
                Material(
                  color: Colors.transparent,
                  child: Text(
                    Localization.keys.loading,
                    style:
                        const TextStyle(fontSize: 16, color: AppColors.outline),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
