import '../models/geo_point.dart';
import '../models/trail_route.dart';
import '../navigation/geo_math.dart';
import 'location_source.dart';

/// A pretend hiker that walks the route, so you can test without a phone.
/// Part of the walk is moved sideways so the off-trail warning can be tested.
class SimulatedLocationSource implements LocationSource {
  final TrailRoute route;

  /// Demo speed. Real hiking is about 1 m/s, so this is much faster.
  final double speedMetersPerSecond;
  final Duration tick;

  /// The hiker strays between these fractions of the route (0 to 1).
  final double offTrailStart;
  final double offTrailEnd;
  final double offTrailMeters;

  SimulatedLocationSource(
    this.route, {
    this.speedMetersPerSecond = 8,
    this.tick = const Duration(seconds: 1),
    this.offTrailStart = 0.4,
    this.offTrailEnd = 0.5,
    this.offTrailMeters = 60,
  });

  @override
  Stream<GeoPoint> positions() async* {
    final length = route.lengthMeters;
    final step = speedMetersPerSecond * tick.inMilliseconds / 1000;
    var travelled = 0.0;

    while (travelled <= length) {
      final fraction = length == 0 ? 0.0 : travelled / length;
      var point = _pointAt(travelled);
      if (fraction >= offTrailStart && fraction <= offTrailEnd) {
        // Move the hiker north of the trail.
        point = GeoPoint(point.lat + offTrailMeters / GeoMath.metersPerDegree, point.lon);
      }
      yield point;
      await Future<void>.delayed(tick);
      travelled += step;
    }

    yield route.points.last;
  }

  GeoPoint _pointAt(double meters) {
    final points = route.points;
    final cumulative = route.cumulativeMeters;
    if (meters <= 0) return points.first;

    for (var i = 0; i < points.length - 1; i++) {
      if (meters <= cumulative[i + 1]) {
        final segment = cumulative[i + 1] - cumulative[i];
        final t = segment == 0 ? 0.0 : (meters - cumulative[i]) / segment;
        return GeoPoint(
          points[i].lat + (points[i + 1].lat - points[i].lat) * t,
          points[i].lon + (points[i + 1].lon - points[i].lon) * t,
        );
      }
    }
    return points.last;
  }
}
