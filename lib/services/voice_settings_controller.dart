import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/voice_settings.dart';
import 'settings_store.dart';

/// Holds the current voice settings and saves every change.
class VoiceSettingsController extends ChangeNotifier {
  final SettingsStore _store;
  VoiceSettings _value = const VoiceSettings();

  VoiceSettingsController(this._store);

  VoiceSettings get value => _value;

  Future<void> load() async {
    _value = await _store.loadVoiceSettings();
    notifyListeners();
  }

  void update(VoiceSettings next, {bool save = true}) {
    _value = next;
    notifyListeners();
    if (save) unawaited(_store.saveVoiceSettings(next));
  }
}
