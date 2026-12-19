import '../models/voice_option.dart';
import 'voice_guide.dart';

/// Placeholder that lists voices but says nothing yet.
class SilentVoiceGuide implements VoiceGuide {
  @override
  List<VoiceOption> get options => const [
        VoiceOption('Filipino · Female', "Uses your phone's offline voices"),
        VoiceOption('Filipino · Male', 'Installed on this phone'),
        VoiceOption('English · Female', 'Installed on this phone'),
        VoiceOption('English · Male', 'Installed on this phone'),
      ];

  @override
  Future<void> speak(
    String text, {
    required int voiceIndex,
    required double speed,
  }) async {}
}
