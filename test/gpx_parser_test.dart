import 'package:flutter_test/flutter_test.dart';
import 'package:trailguide_ph/navigation/gpx_parser.dart';

void main() {
  const gpx = '''<?xml version="1.0"?>
<gpx version="1.1">
  <trk><trkseg>
    <trkpt lat="9.6500" lon="123.8500"><ele>10</ele></trkpt>
    <trkpt lon='123.8510' lat='9.6510'/>
    <trkpt lat="9.6520" lon="123.8520"></trkpt>
  </trkseg></trk>
</gpx>''';

  test('reads every track point, whatever the attribute order or quotes', () {
    final route = GpxParser.parse(gpx, name: 'Test hill');
    expect(route.name, 'Test hill');
    expect(route.points.length, 3);
    expect(route.points[1].lat, 9.6510);
    expect(route.points[1].lon, 123.8510);
    expect(route.lengthMeters, greaterThan(300));
  });

  test('a file with fewer than 2 points is rejected', () {
    expect(
      () => GpxParser.parse('<gpx><trk><trkseg><trkpt lat="1" lon="1"/></trkseg></trk></gpx>', name: 'x'),
      throwsFormatException,
    );
  });
}
