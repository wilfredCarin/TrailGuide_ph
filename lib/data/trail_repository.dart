import '../models/hike_stats.dart';
import '../models/trail.dart';
import '../models/trail_route.dart';

/// Contract for where trail data comes from.
/// Implement it with local storage, Supabase, GPX files, etc.
abstract class TrailRepository {
  Trail get featuredTrail;
  List<Trail> nearbyTrails();
  List<CommunityTrail> communityTrails();
  HikeStats hikeStats();
  List<OfflineMap> offlineMaps();

  /// The GPS line of a trail.
  Future<TrailRoute> routeFor(Trail trail);
}
