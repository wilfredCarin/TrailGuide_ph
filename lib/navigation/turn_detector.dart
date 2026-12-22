import '../models/trail_route.dart';
import 'geo_math.dart';
import 'instruction.dart';

class _Candidate {
  final double atMeters;
  final double delta; // positive = right, negative = left

  const _Candidate(this.atMeters, this.delta);
}

/// Finds the turns on a route by looking at how the direction changes.
/// Gentle curves that never bend sharply are not reported.
class TurnDetector {
  /// Points closer than this are skipped, which smooths out GPS wobble.
  final double minSpacingMeters;

  /// A change of direction smaller than this is not a turn.
  final double minTurnDegrees;

  /// Turns of the same side closer than this are merged into one.
  final double mergeMeters;

  const TurnDetector({
    this.minSpacingMeters = 20,
    this.minTurnDegrees = 35,
    this.mergeMeters = 40,
  });

  List<Instruction> detect(TrailRoute route) {
    final points = route.points;
    final cumulative = route.cumulativeMeters;
    if (points.length < 3) return const [];

    // Keep only points that are far enough apart.
    final kept = <int>[0];
    for (var i = 1; i < points.length; i++) {
      if (cumulative[i] - cumulative[kept.last] >= minSpacingMeters) kept.add(i);
    }
    if (kept.last != points.length - 1) kept.add(points.length - 1);

    // Find the points where the direction changes enough.
    final candidates = <_Candidate>[];
    for (var k = 1; k < kept.length - 1; k++) {
      final before = points[kept[k - 1]];
      final here = points[kept[k]];
      final after = points[kept[k + 1]];
      final delta = _angleBetween(
        GeoMath.bearingDegrees(before, here),
        GeoMath.bearingDegrees(here, after),
      );
      if (delta.abs() >= minTurnDegrees) {
        candidates.add(_Candidate(cumulative[kept[k]], delta));
      }
    }

    // Merge neighbours that turn the same way.
    final merged = <_Candidate>[];
    for (final c in candidates) {
      if (merged.isNotEmpty &&
          c.atMeters - merged.last.atMeters < mergeMeters &&
          (c.delta > 0) == (merged.last.delta > 0)) {
        if (c.delta.abs() > merged.last.delta.abs()) merged[merged.length - 1] = c;
      } else {
        merged.add(c);
      }
    }

    return [
      for (final c in merged)
        Instruction(
          c.atMeters,
          c.delta > 0 ? TurnDirection.right : TurnDirection.left,
          _sharpness(c.delta.abs()),
        ),
    ];
  }

  static double _angleBetween(double from, double to) {
    var d = to - from;
    while (d > 180) {
      d -= 360;
    }
    while (d < -180) {
      d += 360;
    }
    return d;
  }

  static TurnSharpness _sharpness(double degrees) {
    if (degrees < 60) return TurnSharpness.slight;
    if (degrees < 120) return TurnSharpness.normal;
    return TurnSharpness.sharp;
  }
}
