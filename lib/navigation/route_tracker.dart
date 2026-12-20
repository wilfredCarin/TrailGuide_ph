import 'dart:math' as math;

import '../models/geo_point.dart';
import '../models/trail_route.dart';
import 'geo_math.dart';

/// Where a GPS position sits compared with the trail.
class RouteMatch {
  /// How far the hiker is from the nearest point on the trail.
  final double distanceFromRouteMeters;

  /// How far along the trail the nearest point is, from the start.
  final double distanceAlongMeters;

  /// How much trail is left to the end.
  final double remainingMeters;

  const RouteMatch({
    required this.distanceFromRouteMeters,
    required this.distanceAlongMeters,
    required this.remainingMeters,
  });
}

/// Finds the closest spot on a route for any GPS position.
class RouteTracker {
  final TrailRoute route;

  RouteTracker(this.route);

  RouteMatch match(GeoPoint position) {
    final points = route.points;
    final cumulative = route.cumulativeMeters;

    if (points.length < 2) {
      return const RouteMatch(
        distanceFromRouteMeters: 0,
        distanceAlongMeters: 0,
        remainingMeters: 0,
      );
    }

    var bestDistance = double.infinity;
    var bestAlong = 0.0;

    for (var i = 0; i < points.length - 1; i++) {
      final a = points[i];
      final b = points[i + 1];

      // Flat map around the segment start, in meters.
      final cosLat = math.cos(a.lat * math.pi / 180);
      final bx = (b.lon - a.lon) * GeoMath.metersPerDegree * cosLat;
      final by = (b.lat - a.lat) * GeoMath.metersPerDegree;
      final px = (position.lon - a.lon) * GeoMath.metersPerDegree * cosLat;
      final py = (position.lat - a.lat) * GeoMath.metersPerDegree;

      final lengthSquared = bx * bx + by * by;
      final double t = lengthSquared == 0
          ? 0.0
          : ((px * bx + py * by) / lengthSquared).clamp(0.0, 1.0).toDouble();

      final dx = px - bx * t;
      final dy = py - by * t;
      final distance = math.sqrt(dx * dx + dy * dy);

      if (distance < bestDistance) {
        bestDistance = distance;
        bestAlong = cumulative[i] + (cumulative[i + 1] - cumulative[i]) * t;
      }
    }

    return RouteMatch(
      distanceFromRouteMeters: bestDistance,
      distanceAlongMeters: bestAlong,
      remainingMeters: route.lengthMeters - bestAlong,
    );
  }
}
