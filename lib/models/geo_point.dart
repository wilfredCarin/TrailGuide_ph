/// A spot on the earth, in degrees.
class GeoPoint {
  final double lat;
  final double lon;

  const GeoPoint(this.lat, this.lon);

  @override
  String toString() => 'GeoPoint($lat, $lon)';
}
