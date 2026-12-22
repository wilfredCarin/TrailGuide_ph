import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/trail_route.dart';
import '../models/voice_settings.dart';
import '../services/voice_guide.dart';
import 'instruction.dart';
import 'navigation_state.dart';
import 'phrase_book.dart';

/// Decides what the guide should say as the hiker moves.
class VoiceCoach {
  final TrailRoute route;
  final List<Instruction> instructions;
  final VoiceGuide guide;
  final VoiceSettings Function() readSettings;

  /// Called when a turn is announced and vibration is turned on.
  final VoidCallback? onTurnAlert;

  bool muted = false;

  bool _started = false;
  bool _arrivedSpoken = false;
  TrailStatus? _lastStatus;
  int _lastHundred = 0;
  final Set<String> _spoken = {};

  VoiceCoach({
    required this.route,
    required this.instructions,
    required this.guide,
    required this.readSettings,
    this.onTurnAlert,
  });

  PhraseBook get _phrases {
    final options = guide.options;
    final index = readSettings().voiceIndex.clamp(0, options.length - 1).toInt();
    return PhraseBook.forLocale(options[index].locale);
  }

  /// The next turn, if it is within [within] meters ahead.
  UpcomingTurn? upcoming(double alongMeters, {double within = 150}) {
    for (final instruction in instructions) {
      final ahead = instruction.atMeters - alongMeters;
      if (ahead > 0) {
        return ahead <= within ? UpcomingTurn(instruction, ahead) : null;
      }
    }
    return null;
  }

  void onState(NavigationState s) {
    if (s.status == TrailStatus.waiting || s.status == TrailStatus.error) return;

    final settings = readSettings();
    final phrases = _phrases;
    final along = route.lengthMeters - s.remainingMeters;
    final previous = _lastStatus;
    _lastStatus = s.status;

    if (!_started) {
      _started = true;
      _lastHundred = along ~/ 100;
      _say(phrases.start(route.name, s.remainingMeters));
      return;
    }

    if (s.status == TrailStatus.arrived) {
      if (!_arrivedSpoken) {
        _arrivedSpoken = true;
        _say(phrases.arrived());
      }
      return;
    }

    if (s.status == TrailStatus.offTrail) {
      if (previous != TrailStatus.offTrail && settings.offTrailAlerts) {
        _say(phrases.offTrail(s.distanceFromRouteMeters.round()));
      }
      return;
    }

    // On the trail.
    if (previous == TrailStatus.offTrail && settings.offTrailAlerts) {
      _say(phrases.backOnTrail());
    }

    final next = upcoming(along, within: 100);
    if (next != null) {
      final index = instructions.indexOf(next.instruction);
      if (next.distanceMeters <= 30) {
        if (_spoken.add('$index-30')) {
          _spoken.add('$index-100');
          _say(phrases.turnNow(next.instruction));
          if (settings.vibrateOnTurns) onTurnAlert?.call();
        }
      } else if (_spoken.add('$index-100')) {
        final meters = (next.distanceMeters / 10).round() * 10;
        _say(phrases.turnAhead(meters, next.instruction));
      }
    }

    if (settings.announceEvery100) {
      final bucket = along ~/ 100;
      if (bucket > _lastHundred) {
        _lastHundred = bucket;
        _say(phrases.remaining(s.remainingMeters));
      }
    }
  }

  void _say(String text) {
    if (muted) return;
    final settings = readSettings();
    unawaited(guide.speak(text, voiceIndex: settings.voiceIndex, speed: settings.speed));
  }
}
