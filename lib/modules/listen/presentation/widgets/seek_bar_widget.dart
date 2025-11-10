import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/listen/presentation/cubits/listen_cubit.dart';
import 'package:flutter/material.dart';

class SeekBarWidget extends StatelessWidget {
  final Duration position;
  final Duration duration;
  final ListenCubit cubit;

  const SeekBarWidget({
    super.key,
    required this.position,
    required this.duration,
    required this.cubit,
  });

  /// Format duration as MM:SS
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final positionMs = position.inMilliseconds.toDouble();
    final durationMs = duration.inMilliseconds.toDouble();

    // Only show slider when duration is known (real duration)
    if (durationMs == 0) {
      return const SizedBox.shrink();
    }

    // Clamp position to be within valid range
    final clampedPosition = positionMs.clamp(0.0, durationMs);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          // Time indicators row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Current position
              Text(
                _formatDuration(position),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.mediumGray,
                      fontSize: 12,
                    ),
              ),
              // Total duration
              Text(
                _formatDuration(duration),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.mediumGray,
                      fontSize: 12,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          // Slider
          Slider(
            value: clampedPosition,
            min: 0.0,
            max: durationMs,
            onChanged: (double value) {
              final newPos = Duration(milliseconds: value.toInt());
              cubit.seekTo(newPos);
            },
          ),
        ],
      ),
    );
  }
}
