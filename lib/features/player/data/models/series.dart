// Isar collection stub — isar removed due to AGP incompatibility.
// These models are not used; home feature uses SeriesDto and Series domain entity directly.
class Series {
  int id = 0;
  String remoteId = '';
  String title = '';
  String? coverUrl;
  String? description;
  DateTime updatedAt = DateTime.now();
}
