import '../models/geo_point.dart';
import '../models/hike_stats.dart';
import '../models/trail.dart';
import '../models/trail_route.dart';
import 'trail_repository.dart';

/// Fake data for the mockup. Replace later with a real data source.
class SampleTrailRepository implements TrailRepository {
  // A made-up test route near Cebu City. It is NOT a real hiking trail.
  static const List<GeoPoint> _testRoutePoints = [
    GeoPoint(10.3100, 123.8900),
    GeoPoint(10.3110, 123.8908),
    GeoPoint(10.3120, 123.8915),
    GeoPoint(10.3135, 123.8918),
    GeoPoint(10.3150, 123.8925),
    GeoPoint(10.3162, 123.8938),
    GeoPoint(10.3170, 123.8950),
    GeoPoint(10.3185, 123.8955),
    GeoPoint(10.3200, 123.8962),
  ];

  @override
  Trail get featuredTrail => const Trail(
        name: 'Osmeña Peak',
        area: 'Dalaguete, Cebu',
        difficulty: 'Easy',
        distanceKm: 1.2,
        minutesUp: 25,
        mapSizeMb: 18,
        description:
            'Short climb to the highest point in Cebu with a view over the jagged ridgeline. Sample data for this mockup.',
      );

  @override
  List<Trail> nearbyTrails() => const [
        Trail(name: 'Kawasan Falls canyon path', area: 'Badian', difficulty: 'Moderate', distanceKm: 4.5, mapSizeMb: 22),
        Trail(name: 'Mt. Manunggal ridge', area: 'Balamban', difficulty: 'Hard', distanceKm: 7, mapSizeMb: 30),
        Trail(name: 'Tops Lookout', area: 'Cebu City', difficulty: 'Easy', distanceKm: 2, saved: true),
      ];

  @override
  List<CommunityTrail> communityTrails() => const [
        CommunityTrail(name: 'Osmeña Peak · Sunrise route', area: 'Dalaguete', difficulty: 'Easy', distanceKm: 2.1, author: 'Ana', hikes: 2100),
        CommunityTrail(name: 'Kawasan Falls canyon path', area: 'Badian', difficulty: 'Moderate', distanceKm: 4.5, author: 'Jun', hikes: 1400),
        CommunityTrail(name: 'Mt. Manunggal ridge', area: 'Balamban', difficulty: 'Hard', distanceKm: 7, author: 'Liza', hikes: 860),
      ];

  @override
  HikeStats hikeStats() => const HikeStats(
        hikes: 12,
        totalKm: 38.4,
        climbedMeters: 1920,
        lastHikeName: 'Osmeña Peak',
        lastHikeInfo: 'Dec 14 · 1.2 km · 41 min',
      );

  @override
  List<OfflineMap> offlineMaps() => const [
        OfflineMap('Dalaguete area', 18),
        OfflineMap('Badian and Moalboal', 22),
      ];

  @override
  TrailRoute routeFor(Trail trail) =>
      TrailRoute('${trail.name} (test route)', _testRoutePoints);
}
