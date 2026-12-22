import 'package:flutter_tts/flutter_tts.dart';

import '../models/voice_option.dart';
import 'voice_guide.dart';

/// Speaks with the phone's built-in text-to-speech (works offline).
/// The voices you hear depend on what is installed on the phone.
class TtsVoiceGuide implements VoiceGuide {
  final FlutterTts _tts = FlutterTts();

  @override
  List<VoiceOption> get options => const [
        VoiceOption('Filipino · Female', "Uses your phone's offline voices",
            locale: 'fil-PH', female: true),
        VoiceOption('Filipino · Male', 'Needs a Filipino voice installed',
            locale: 'fil-PH', female: false),
        VoiceOption('English · Female', 'Installed on most phones',
            locale: 'en-US', female: true),
        VoiceOption('English · Male', 'Installed on most phones',
            locale: 'en-US', female: false),
      ];

  @override
  Future<void> speak(
    String text, {
    required int voiceIndex,
    required double speed,
  }) async {
    final option = options[voiceIndex.clamp(0, options.length - 1).toInt()];
    try {
      await _tts.setLanguage(option.locale);
      // 0.5 is normal speed for text-to-speech, so 1.0x maps to 0.5.
      await _tts.setSpeechRate((0.5 * speed).clamp(0.1, 1.0).toDouble());
      await _tts.setPitch(option.female ? 1.1 : 0.8);
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {
      // If the phone has no voice for this language, stay quiet instead of crashing.
    }
  }

  @override
  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
