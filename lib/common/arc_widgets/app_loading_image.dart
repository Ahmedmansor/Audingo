import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:audingo/common/widgets/loading_indicator_widget.dart';

import '../../resources/image_paths.dart';

class AppLoadingImage extends StatelessWidget {
  final String imageUrl;
  final bool isCircle;
  final String? defaultImage;

  const AppLoadingImage({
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
          placeholder: (context, url) => const Padding(
            padding: EdgeInsets.all(2),
            child: LoadingIndicatorWidget(),
          ),
          errorWidget: (context, url, error) =>
              Image.asset(defaultImage ?? ImagePaths.empty),
        ),
      ),
    );
  }
}
