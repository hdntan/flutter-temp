import 'package:flutter/material.dart';

class PlayerProgressBar extends StatelessWidget {
  final Duration position;
  final Duration duration;
  final ValueChanged<Duration>? onSeek;

  const PlayerProgressBar({
    super.key,
    required this.position,
    required this.duration,
    this.onSeek,
  });

  @override
  Widget build(BuildContext context) {
    final max = duration.inMilliseconds.toDouble();
    final val = position.inMilliseconds
        .toDouble()
        .clamp(0.0, max == 0 ? 1.0 : max);
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 2,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
      ),
      child: Slider(
        value: val,
        max: max == 0 ? 1.0 : max,
        onChanged: onSeek == null
            ? null
            : (v) => onSeek!(Duration(milliseconds: v.toInt())),
      ),
    );
  }
}
