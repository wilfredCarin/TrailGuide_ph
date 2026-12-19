class HikeStats {
  final int hikes;
  final double totalKm;
  final int climbedMeters;
  final String lastHikeName;
  final String lastHikeInfo;

  const HikeStats({
    required this.hikes,
    required this.totalKm,
    required this.climbedMeters,
    required this.lastHikeName,
    required this.lastHikeInfo,
  });

  String get distanceLabel => '$totalKm km';

  String get climbedLabel => climbedMeters >= 1000
      ? '${climbedMeters ~/ 1000},${(climbedMeters % 1000).toString().padLeft(3, '0')} m'
      : '$climbedMeters m';
}

class OfflineMap {
  final String name;
  final int sizeMb;

  const OfflineMap(this.name, this.sizeMb);

  String get sizeLabel => '$sizeMb MB';
}
