import 'package:flutter/material.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/resources/image_paths.dart';

class CircularCloseButton extends StatelessWidget {
  final VoidCallback? onClose;
  final double? size;
  final Color? bgColor;

  const CircularCloseButton({super.key, this.onClose, this.size, this.bgColor});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClose ?? () => Navigator.pop(context),
      child: Container(
        width: size ?? 32,
        height: size ?? 32,
        decoration: BoxDecoration(
          color:bgColor ?? Colors.white,
          borderRadius: BorderRadius.circular(100),
        ),
        child: const Center(
          child: SvgAsset(ImagePaths.icClose,iconSize: 12,),
        ),
      ),
    );
  }
}
