import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:audingo/common/widgets/loading_indicator_widget.dart';

class AppNetworkImage extends StatelessWidget {
  final String imageUrl;
  final bool isCircle;
  final String? defaultImage;

  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.isCircle = false,
    this.defaultImage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      width: 24,
      child: ClipRRect(
        borderRadius: isCircle
            ? const BorderRadius.all(Radius.circular(12))
            : BorderRadius.zero,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: isCircle ? BoxFit.fill : null,
          placeholder: (context, url) => Container(
            margin: const EdgeInsets.all(2),
            child: const LoadingIndicatorWidget(),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.error_outline),
        ),
      ),
    );
  }
}
