import '../data/sample_trail_repository.dart';
import '../data/trail_repository.dart';
import '../models/trail_route.dart';
import '../services/geolocator_location_source.dart';
import '../services/location_source.dart';
import '../services/settings_store.dart';
import '../services/shared_prefs_settings_store.dart';
import '../services/simulated_location_source.dart';
import '../services/tts_voice_guide.dart';
import '../services/voice_guide.dart';
import '../services/voice_settings_controller.dart';

/// One place to swap implementations later
/// (for example SampleTrailRepository -> SupabaseTrailRepository).
class AppServices {
  AppServices._();

  static final TrailRepository trails = SampleTrailRepository();
  static final VoiceGuide voice = TtsVoiceGuide();

  static final SettingsStore settingsStore = SharedPrefsSettingsStore();
  static final VoiceSettingsController voiceSettings =
      VoiceSettingsController(settingsStore);

  /// true = a pretend hiker walks the route.
  /// false = real GPS (phone, or the browser's location in Chrome).
  static const bool useSimulatedGps = true;

  static LocationSource locationFor(TrailRoute route) =>
      useSimulatedGps ? SimulatedLocationSource(route) : GeolocatorLocationSource();
}
