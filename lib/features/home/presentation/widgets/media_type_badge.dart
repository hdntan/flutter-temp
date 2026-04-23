import 'package:flutter/material.dart';
import '../../../../core/enums/media_type.dart';

class MediaTypeBadge extends StatelessWidget {
  final MediaType type;

  const MediaTypeBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final isAudio = type == MediaType.audio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isAudio
            ? Colors.deepPurple.withValues(alpha: 0.15)
            : Colors.teal.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        isAudio ? 'AUDIO' : 'VIDEO',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: isAudio ? Colors.deepPurple : Colors.teal,
        ),
      ),
    );
  }
}
