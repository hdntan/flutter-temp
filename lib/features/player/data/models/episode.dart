// Isar collection stub — isar removed due to AGP incompatibility.
// Not used; player feature uses MediaItem domain entity directly.
class Episode {
  int id = 0;
  String remoteId = '';
  String title = '';
  String mediaUrl = '';
  String type = 'audio';
  String? thumbnailUrl;
  int durationMs = 0;
  String? description;
  int seriesOrder = 0;
}
