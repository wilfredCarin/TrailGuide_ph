import 'package:geolocator/geolocator.dart';

import '../models/geo_point.dart';
import 'location_source.dart';

/// Real GPS from the phone (or the browser's location in Chrome).
class GeolocatorLocationSource implements LocationSource {
  @override
  Stream<GeoPoint> positions() async* {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const LocationPermissionException('Location permission was denied.');
    }

    yield* Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 3,
      ),
    ).map((p) => GeoPoint(p.latitude, p.longitude));
  }
}
