import 'package:flutter/material.dart';
import '../../domain/entities/episode.dart';
import '../../../../core/enums/media_type.dart';
import 'media_type_badge.dart';

class EpisodeListItem extends StatelessWidget {
  final Episode episode;
  final VoidCallback onTap;

  const EpisodeListItem({super.key, required this.episode, required this.onTap});

  String _formatDuration(int ms) {
    final total = Duration(milliseconds: ms);
    final h = total.inHours;
    final m = total.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = total.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: episode.thumbnailUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(episode.thumbnailUrl!, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _icon(theme)),
              )
            : _icon(theme),
      ),
      title: Text(
        episode.title,
        style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Row(
        children: [
          MediaTypeBadge(type: episode.type),
          const SizedBox(width: 8),
          if (episode.durationMs > 0)
            Text(
              _formatDuration(episode.durationMs),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
      trailing: Icon(
        episode.type == MediaType.audio ? Icons.headphones : Icons.play_arrow,
        color: theme.colorScheme.primary,
      ),
    );
  }

  Widget _icon(ThemeData theme) => Icon(
        Icons.music_note,
        color: theme.colorScheme.outlineVariant,
      );
}
