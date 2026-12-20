import '../navigation/geo_math.dart';
import 'geo_point.dart';

/// A trail as a line of GPS points (for example from a GPX file).
class TrailRoute {
  final String name;
  final List<GeoPoint> points;

  /// Distance in meters from the start to each point.
  final List<double> cumulativeMeters;

  TrailRoute(this.name, this.points) : cumulativeMeters = _cumulative(points);

  double get lengthMeters => cumulativeMeters.isEmpty ? 0 : cumulativeMeters.last;

  static List<double> _cumulative(List<GeoPoint> points) {
    final result = <double>[];
    var total = 0.0;
    for (var i = 0; i < points.length; i++) {
      if (i > 0) total += GeoMath.distanceMeters(points[i - 1], points[i]);
      result.add(total);
    }
    return result;
  }
}
