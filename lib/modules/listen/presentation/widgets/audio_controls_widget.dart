import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:flutter/material.dart';

class AudioControlsWidget extends StatelessWidget {
  final bool isPlaying;
  final double playbackRate;
  final double fontSize;
  final ListenCubit cubit;

  const AudioControlsWidget({
    super.key,
    required this.isPlaying,
    required this.playbackRate,
    required this.fontSize,
    required this.cubit,
  });

  void _showFontSizeMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Current font size display
            Text(
              Localization.keys.fontSize(fontSize.toInt()),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
            Gaps.dp20,
            // Three buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Decrease button
                _FontSizeButton(
                  icon: ImagePaths.icFontDecrease,
                  label: Localization.keys.decrease,
                  onTap: () {
                    cubit.decreaseFontSize();
                    Navigator.pop(context);
                  },
                ),
                // Default button
                _FontSizeButton(
                  icon: null,
                  label: Localization.keys.defaultText,
                  fontSize: 14.0,
                  onTap: () {
                    cubit.resetFontSize();
                    Navigator.pop(context);
                  },
                ),
                // Increase button
                _FontSizeButton(
                  icon: ImagePaths.icFontIncrease,
                  label: Localization.keys.increase,
                  onTap: () {
                    cubit.increaseFontSize();
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Font size button on left
        Positioned(
          bottom: 8,
          left: 0,
          child: GestureDetector(
            onTap: () => _showFontSizeMenu(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: SvgAsset(
                ImagePaths.icFontSize,
                iconSize: 24,
              ),
            ),
          ),
        ),
        // Speed meter button on right
        Positioned(
          bottom: 8,
          right: 0,
          child: PopupMenuButton<double>(
            initialValue: playbackRate,
            icon: SvgAsset(
              ImagePaths.icSpeedMeter,
              iconSize: 24,
              color: Theme.of(context).iconTheme.color,
            ),
            onSelected: (rate) => cubit.setPlaybackRate(rate),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 0.5,
                child: Text(
                  '0.5x',
                  selectionColor: AppColors.primary,
                ),
              ),
              PopupMenuItem(value: 0.6, child: Text('0.6x')),
              PopupMenuItem(value: 0.7, child: Text('0.7x')),
              PopupMenuItem(value: 0.8, child: Text('0.8x')),
              PopupMenuItem(value: 0.9, child: Text('0.9x')),
              PopupMenuItem(
                value: 1.0,
                enabled: true,
                child: Text(
                  '1.0x',
                  selectionColor: AppColors.primary,
                ),
              ),
              PopupMenuItem(value: 1.1, child: Text('1.1x')),
              PopupMenuItem(value: 1.2, child: Text('1.2x')),
              PopupMenuItem(value: 1.3, child: Text('1.3x')),
              PopupMenuItem(value: 1.4, child: Text('1.4x')),
              PopupMenuItem(value: 1.5, child: Text('1.5x')),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: cubit.previousLine,
                child: SvgAsset(
                  ImagePaths.icPreviousBackward,
                  iconSize: 32,
                  color: Theme.of(context).iconTheme.color,
                ),
              ),
              // Play and Pause Button
              GestureDetector(
                onTap: cubit.togglePlayPause,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.black,
                    size: 32,
                  ),
                ),
              ),
              GestureDetector(
                onTap: cubit.nextLine,
                child: SvgAsset(
                  ImagePaths.icNextForward,
                  iconSize: 32,
                  color: Theme.of(context).iconTheme.color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FontSizeButton extends StatelessWidget {
  final String? icon;
  final String label;
  final VoidCallback onTap;
  final double? fontSize;

  const _FontSizeButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              SvgAsset(
                icon!,
                iconSize: 28,
                color: AppColors.primary,
              )
            else
              Text(
                '${fontSize?.toInt()}',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
