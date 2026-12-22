import '../models/geo_point.dart';
import '../models/trail_route.dart';

/// Reads the track points of a GPX file (the file a hiking app exports).
class GpxParser {
  GpxParser._();

  static final RegExp _pointTag = RegExp(r'<(?:trkpt|rtept)\b[^>]*>', caseSensitive: false);
  static final RegExp _lat = RegExp(r'''\blat\s*=\s*["']([^"']+)["']''', caseSensitive: false);
  static final RegExp _lon = RegExp(r'''\blon\s*=\s*["']([^"']+)["']''', caseSensitive: false);

  static TrailRoute parse(String xml, {required String name}) {
    final points = <GeoPoint>[];
    for (final match in _pointTag.allMatches(xml)) {
      final tag = match.group(0)!;
      final lat = double.tryParse(_lat.firstMatch(tag)?.group(1) ?? '');
      final lon = double.tryParse(_lon.firstMatch(tag)?.group(1) ?? '');
      if (lat != null && lon != null) points.add(GeoPoint(lat, lon));
    }
    if (points.length < 2) {
      throw const FormatException('The GPX file needs at least 2 track points.');
    }
    return TrailRoute(name, points);
  }
}
