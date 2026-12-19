import '../models/voice_option.dart';

/// Contract for the spoken guide.
/// Later: TtsVoiceGuide implements VoiceGuide using flutter_tts.
abstract class VoiceGuide {
  List<VoiceOption> get options;

  Future<void> speak(
    String text, {
    required int voiceIndex,
    required double speed,
  });
}
