import 'package:flutter_test/flutter_test.dart';
import 'package:trailguide_ph/models/geo_point.dart';
import 'package:trailguide_ph/models/trail_route.dart';
import 'package:trailguide_ph/navigation/geo_math.dart';
import 'package:trailguide_ph/navigation/route_tracker.dart';
import 'package:trailguide_ph/services/simulated_location_source.dart';

void main() {
  // A straight east-west route on the equator, about 1.1 km long.
  final route = TrailRoute('test', const [GeoPoint(0, 0), GeoPoint(0, 0.01)]);
  final tracker = RouteTracker(route);

  test('one degree of latitude is about 111 km', () {
    final d = GeoMath.distanceMeters(const GeoPoint(0, 0), const GeoPoint(1, 0));
    expect(d, closeTo(111195, 300));
  });

  test('route length matches the distance between its points', () {
    expect(route.lengthMeters, closeTo(1112, 5));
  });

  test('a point in the middle of the trail is halfway along and on the trail', () {
    final m = tracker.match(const GeoPoint(0, 0.005));
    expect(m.distanceFromRouteMeters, lessThan(1));
    expect(m.distanceAlongMeters, closeTo(556, 5));
    expect(m.remainingMeters, closeTo(556, 5));
  });

  test('a point 50 m north of the trail is 50 m off the trail', () {
    final north50 = 50 / GeoMath.metersPerDegree;
    final m = tracker.match(GeoPoint(north50, 0.005));
    expect(m.distanceFromRouteMeters, closeTo(50, 1));
  });

  test('a point before the start snaps to the start', () {
    final m = tracker.match(const GeoPoint(0, -0.001));
    expect(m.distanceAlongMeters, closeTo(0, 0.5));
    expect(m.distanceFromRouteMeters, closeTo(111, 2));
  });

  test('the simulated hiker reaches the end and strays off the trail on the way', () async {
    final source = SimulatedLocationSource(
      route,
      speedMetersPerSecond: 50000,
      tick: const Duration(milliseconds: 1),
    );
    final positions = await source.positions().toList();

    expect(positions.last.lon, closeTo(0.01, 1e-9));
    final strayed = positions.any((p) => tracker.match(p).distanceFromRouteMeters > 30);
    expect(strayed, isTrue);
  });
}
