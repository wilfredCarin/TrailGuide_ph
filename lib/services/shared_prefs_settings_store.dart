import 'package:shared_preferences/shared_preferences.dart';

import '../models/voice_settings.dart';
import 'settings_store.dart';

class SharedPrefsSettingsStore implements SettingsStore {
  static const _voice = 'voice_index';
  static const _speed = 'voice_speed';
  static const _offTrail = 'off_trail_alerts';
  static const _every100 = 'announce_every_100';
  static const _vibrate = 'vibrate_on_turns';

  @override
  Future<VoiceSettings> loadVoiceSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return VoiceSettings(
      voiceIndex: prefs.getInt(_voice) ?? 0,
      speed: prefs.getDouble(_speed) ?? 1.0,
      offTrailAlerts: prefs.getBool(_offTrail) ?? true,
      announceEvery100: prefs.getBool(_every100) ?? false,
      vibrateOnTurns: prefs.getBool(_vibrate) ?? true,
    );
  }

  @override
  Future<void> saveVoiceSettings(VoiceSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_voice, settings.voiceIndex);
    await prefs.setDouble(_speed, settings.speed);
    await prefs.setBool(_offTrail, settings.offTrailAlerts);
    await prefs.setBool(_every100, settings.announceEvery100);
    await prefs.setBool(_vibrate, settings.vibrateOnTurns);
  }
}
