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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Slider(
        value: position.inMilliseconds.toDouble(),
        min: 0.0,
        max: duration.inMilliseconds.toDouble(),
        onChanged: (double value) {
          final newPos = Duration(milliseconds: value.toInt());
          cubit.seekTo(newPos);
        },
      ),
    );
  }
}
