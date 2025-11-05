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
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Slider(
        value: clampedPosition,
        min: 0.0,
        max: durationMs,
        onChanged: (double value) {
          final newPos = Duration(milliseconds: value.toInt());
          cubit.seekTo(newPos);
        },
      ),
    );
  }
}
