import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// An enum to represent the possible states of the image loading process.
enum _ImageLoadState {
  loading,
  loaded,
  failed,
}

/// A widget that displays a shimmer effect while a network image is loading.
/// It uses a fade transition to switch to the loaded image or a fallback asset
/// if the network request fails.
class FadeInImageWithShimmer extends StatefulWidget {
  const FadeInImageWithShimmer({
    super.key,
    required this.imageUrl,
    this.assetPath,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.fallbackWidget,
    this.duration = const Duration(milliseconds: 300),
    this.disableCache = false,
  }) : assert(
          fallbackWidget != null || assetPath != null,
          'Either fallbackWidget or assetPath must be provided.',
        );

  final String imageUrl;
  final String? assetPath;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Duration duration;
  final Widget? fallbackWidget;
  final bool disableCache;

  @override
  State<FadeInImageWithShimmer> createState() => _FadeInImageWithShimmerState();
}

class _FadeInImageWithShimmerState extends State<FadeInImageWithShimmer> {
  _ImageLoadState _currentState = _ImageLoadState.loading;
  ImageStream? _imageStream;
  ImageStreamListener? _listener;

  @override
  void initState() {
    super.initState();
    // Pre-cache the network image to get its loading state.
    final imageProvider = NetworkImage(
      widget.imageUrl,
      headers: widget.disableCache ? const {'Cache-Control': 'no-cache'} : null,
    );

    _imageStream = imageProvider.resolve(const ImageConfiguration());
    _listener = ImageStreamListener(
      (info, call) {
        if (mounted) {
          setState(() => _currentState = _ImageLoadState.loaded);
        }
      },
      onError: (dynamic error, StackTrace? stackTrace) {
        if (mounted) {
          setState(() => _currentState = _ImageLoadState.failed);
        }
      },
    );

    _imageStream!.addListener(_listener!);
  }

  @override
  void dispose() {
    // It's crucial to remove the listener to prevent memory leaks.
    if (_imageStream != null && _listener != null) {
      _imageStream!.removeListener(_listener!);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: AnimatedSwitcher(
        duration: widget.duration,
        child: _buildChildForState(),
      ),
    );
  }

  Widget _buildChildForState() {
    switch (_currentState) {
      case _ImageLoadState.loading:
        return Shimmer.fromColors(
          key: const ValueKey('shimmer_loading'),
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: widget.height,
            width: widget.width,
            color: Colors.white,
          ),
        );
      case _ImageLoadState.loaded:
        return Image.network(
          key: const ValueKey('network_image'),
          widget.imageUrl,
          height: widget.height,
          width: widget.width,
          fit: widget.fit,
        );
      case _ImageLoadState.failed:
        return widget.fallbackWidget ??
            Image.asset(
              key: const ValueKey('asset_image'),
              widget.assetPath!,
              height: widget.height,
              width: widget.width,
              fit: widget.fit,
            );
    }
  }
}
