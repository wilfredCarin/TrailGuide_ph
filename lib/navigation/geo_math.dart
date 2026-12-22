import 'dart:math' as math;

import '../models/geo_point.dart';

/// Distance and direction maths for GPS points.
class GeoMath {
  GeoMath._();

  static const double earthRadiusMeters = 6371000;

  /// Meters in one degree of latitude.
  static const double metersPerDegree = earthRadiusMeters * math.pi / 180;

  static double _rad(double degrees) => degrees * math.pi / 180;

  /// Straight-line distance over the earth's surface (haversine formula).
  static double distanceMeters(GeoPoint a, GeoPoint b) {
    final dLat = _rad(b.lat - a.lat);
    final dLon = _rad(b.lon - a.lon);
    final sinLat = math.sin(dLat / 2);
    final sinLon = math.sin(dLon / 2);
    final h = sinLat * sinLat +
        math.cos(_rad(a.lat)) * math.cos(_rad(b.lat)) * sinLon * sinLon;
    return 2 * earthRadiusMeters * math.asin(math.sqrt(h.clamp(0.0, 1.0)));
  }

  /// Compass direction from a to b: 0 = north, 90 = east, 180 = south.
  static double bearingDegrees(GeoPoint a, GeoPoint b) {
    final lat1 = _rad(a.lat);
    final lat2 = _rad(b.lat);
    final dLon = _rad(b.lon - a.lon);
    final y = math.sin(dLon) * math.cos(lat2);
    final x = math.cos(lat1) * math.sin(lat2) -
        math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
    return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
  }
}
