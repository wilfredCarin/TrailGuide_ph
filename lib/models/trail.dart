class Trail {
  final String name;
  final String area;
  final String difficulty;
  final double distanceKm;
  final int minutesUp;
  final int mapSizeMb;
  final String description;
  final bool saved;

  /// Path of a GPX file in the app's assets, if this trail has real data.
  final String? gpxAsset;

  const Trail({
    required this.name,
    required this.area,
    required this.difficulty,
    required this.distanceKm,
    this.minutesUp = 0,
    this.mapSizeMb = 0,
    this.description = '',
    this.saved = false,
    this.gpxAsset,
  });

  String get distanceLabel {
    if (distanceKm <= 0) return 'distance not set';
    return distanceKm == distanceKm.roundToDouble()
        ? '${distanceKm.toInt()} km'
        : '$distanceKm km';
  }

  String get summary => '$area · $difficulty · $distanceLabel';

  String get actionLabel => saved ? 'Saved' : 'Download';
}

/// A trail recorded and shared by a Plus member.
class CommunityTrail extends Trail {
  final String author;
  final int hikes;

  const CommunityTrail({
    required super.name,
    required super.area,
    required super.difficulty,
    required super.distanceKm,
    required this.author,
    required this.hikes,
    super.minutesUp,
    super.mapSizeMb,
    super.description,
    super.saved,
  });

  String get authorLabel => 'by $author · Plus member';

  String get hikesLabel =>
      hikes >= 1000 ? '${(hikes / 1000).toStringAsFixed(1)}k hikes' : '$hikes hikes';
}
