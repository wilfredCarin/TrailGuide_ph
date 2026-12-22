import 'package:flutter_test/flutter_test.dart';
import 'package:trailguide_ph/models/geo_point.dart';
import 'package:trailguide_ph/models/trail_route.dart';
import 'package:trailguide_ph/navigation/instruction.dart';
import 'package:trailguide_ph/navigation/turn_detector.dart';

void main() {
  const detector = TurnDetector();

  test('a straight route has no turns', () {
    final route = TrailRoute('straight', const [GeoPoint(0, 0), GeoPoint(0, 0.001), GeoPoint(0, 0.002)]);
    expect(detector.detect(route), isEmpty);
  });

  test('east then north is a left turn at the corner', () {
    final route = TrailRoute('left', const [GeoPoint(0, 0), GeoPoint(0, 0.001), GeoPoint(0.001, 0.001)]);
    final turns = detector.detect(route);
    expect(turns.length, 1);
    expect(turns.first.direction, TurnDirection.left);
    expect(turns.first.sharpness, TurnSharpness.normal);
    expect(turns.first.atMeters, closeTo(111, 2));
  });

  test('east then south is a right turn', () {
    final route = TrailRoute('right', const [GeoPoint(0, 0), GeoPoint(0, 0.001), GeoPoint(-0.001, 0.001)]);
    final turns = detector.detect(route);
    expect(turns.length, 1);
    expect(turns.first.direction, TurnDirection.right);
  });

  test('a U-turn is a sharp turn', () {
    final route = TrailRoute('uturn', const [GeoPoint(0, 0), GeoPoint(0, 0.001), GeoPoint(0.0002, 0.0)]);
    final turns = detector.detect(route);
    expect(turns.length, 1);
    expect(turns.first.sharpness, TurnSharpness.sharp);
  });
}
