import '../models/voice_settings.dart';

/// Contract for saving settings on the phone.
abstract class SettingsStore {
  Future<VoiceSettings> loadVoiceSettings();
  Future<void> saveVoiceSettings(VoiceSettings settings);
}
