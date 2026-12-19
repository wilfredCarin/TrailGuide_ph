import '../data/sample_trail_repository.dart';
import '../data/trail_repository.dart';
import '../services/silent_voice_guide.dart';
import '../services/voice_guide.dart';

/// One place to swap implementations later
/// (for example SampleTrailRepository -> SupabaseTrailRepository).
class AppServices {
  AppServices._();

  static final TrailRepository trails = SampleTrailRepository();
  static final VoiceGuide voice = SilentVoiceGuide();
}
