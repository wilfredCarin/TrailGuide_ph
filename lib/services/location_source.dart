import '../models/geo_point.dart';

/// Where GPS positions come from.
/// Real phone GPS and the simulated hiker both follow this contract.
abstract class LocationSource {
  Stream<GeoPoint> positions();
}

class LocationPermissionException implements Exception {
  final String message;

  const LocationPermissionException(this.message);

  @override
  String toString() => message;
}
