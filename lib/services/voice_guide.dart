import '../models/voice_option.dart';

/// Contract for the spoken guide.
/// TtsVoiceGuide uses the phone's text-to-speech.
abstract class VoiceGuide {
  List<VoiceOption> get options;

  Future<void> speak(
    String text, {
    required int voiceIndex,
    required double speed,
  });

  Future<void> stop();
}
