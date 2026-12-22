import '../models/voice_option.dart';
import 'voice_guide.dart';

/// Placeholder that lists voices but says nothing.
class SilentVoiceGuide implements VoiceGuide {
  @override
  List<VoiceOption> get options => const [
        VoiceOption('Filipino · Female', 'Silent placeholder', locale: 'fil-PH'),
        VoiceOption('English · Female', 'Silent placeholder'),
      ];

  @override
  Future<void> speak(
    String text, {
    required int voiceIndex,
    required double speed,
  }) async {}

  @override
  Future<void> stop() async {}
}
