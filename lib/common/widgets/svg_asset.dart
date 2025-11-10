import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgAsset extends StatelessWidget {
  final String assetPath;
  final Color? color;
  final double? iconSize;
  final bool matchTextDirection;

  const SvgAsset(
    this.assetPath, {
    super.key,
    this.color,
    this.matchTextDirection = true,
    this.iconSize,
  });

  factory SvgAsset.icon(
    String iconName, {
    Color? color,
    double? iconSize,
    Key? key,
    bool matchTextDirection = true,
  }) {
    return SvgAsset(
      'assets/icons/ic_$iconName.svg',
      color: color,
      iconSize: iconSize,
      key: key,
      matchTextDirection: matchTextDirection,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      matchTextDirection: matchTextDirection,
      height: iconSize,
      width: iconSize,
      colorFilter:
          color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
      placeholderBuilder: (context) => SizedBox(
        width: iconSize ?? 20,
        height: iconSize ?? 20,
        child: const Center(
          child: SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
        ),
      ),
    );
  }
}
