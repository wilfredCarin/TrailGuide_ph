import '../data/sample_trail_repository.dart';
import '../data/trail_repository.dart';
import '../models/trail_route.dart';
import '../services/geolocator_location_source.dart';
import '../services/location_source.dart';
import '../services/silent_voice_guide.dart';
import '../services/simulated_location_source.dart';
import '../services/voice_guide.dart';

/// One place to swap implementations later
/// (for example SampleTrailRepository -> SupabaseTrailRepository).
class AppServices {
  AppServices._();

  static final TrailRepository trails = SampleTrailRepository();
  static final VoiceGuide voice = SilentVoiceGuide();

  /// true = a pretend hiker walks the test route.
  /// false = real GPS (phone, or the browser's location in Chrome).
  static const bool useSimulatedGps = true;

  static LocationSource locationFor(TrailRoute route) =>
      useSimulatedGps ? SimulatedLocationSource(route) : GeolocatorLocationSource();
}
