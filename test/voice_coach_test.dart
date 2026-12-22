import 'package:flutter_test/flutter_test.dart';
import 'package:trailguide_ph/models/geo_point.dart';
import 'package:trailguide_ph/models/trail_route.dart';
import 'package:trailguide_ph/models/voice_option.dart';
import 'package:trailguide_ph/models/voice_settings.dart';
import 'package:trailguide_ph/navigation/navigation_state.dart';
import 'package:trailguide_ph/navigation/turn_detector.dart';
import 'package:trailguide_ph/navigation/voice_coach.dart';
import 'package:trailguide_ph/services/voice_guide.dart';

/// A pretend voice that writes down what it was asked to say.
class _FakeGuide implements VoiceGuide {
  final List<String> spoken = [];

  @override
  List<VoiceOption> get options => const [VoiceOption('English', 'test')];

  @override
  Future<void> speak(String text, {required int voiceIndex, required double speed}) async {
    spoken.add(text);
  }

  @override
  Future<void> stop() async {}
}

void main() {
  // East for about 556 m, then a left turn and north for about 556 m.
  final route = TrailRoute('Test hill', const [
    GeoPoint(0, 0),
    GeoPoint(0, 0.005),
    GeoPoint(0.005, 0.005),
  ]);
  final instructions = const TurnDetector().detect(route);

  NavigationState at(double along, {TrailStatus status = TrailStatus.onTrail, double off = 0}) {
    return NavigationState(
      status: status,
      remainingMeters: route.lengthMeters - along,
      distanceFromRouteMeters: off,
      progress: along / route.lengthMeters,
    );
  }

  VoiceCoach makeCoach(_FakeGuide guide, {VoiceSettings settings = const VoiceSettings()}) {
    return VoiceCoach(
      route: route,
      instructions: instructions,
      guide: guide,
      readSettings: () => settings,
    );
  }

  test('says the start line once', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide);
    coach.onState(at(0));
    coach.onState(at(10));
    expect(guide.spoken.length, 1);
    expect(guide.spoken.first, contains('Starting Test hill'));
  });

  test('announces a turn when 100 m away and again when close', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide);
    coach.onState(at(0));
    coach.onState(at(400)); // 156 m before the turn: too far, nothing said
    expect(guide.spoken.length, 1);

    coach.onState(at(470)); // about 86 m before the turn
    expect(guide.spoken.last, 'In 90 meters, turn left.');

    coach.onState(at(535)); // about 21 m before the turn
    expect(guide.spoken.last, 'Turn left now.');
    expect(guide.spoken.length, 3);
  });

  test('warns when off the trail and when back on it', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide);
    coach.onState(at(0));
    coach.onState(at(100, status: TrailStatus.offTrail, off: 60));
    expect(guide.spoken.last, contains('off the trail'));
    coach.onState(at(110));
    expect(guide.spoken.last, contains('back on the trail'));
  });

  test('says arrived once', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide);
    coach.onState(at(0));
    coach.onState(at(1100, status: TrailStatus.arrived));
    coach.onState(at(1105, status: TrailStatus.arrived));
    expect(guide.spoken.where((t) => t.contains('arrived')).length, 1);
  });

  test('stays quiet when muted', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide)..muted = true;
    coach.onState(at(0));
    coach.onState(at(470));
    expect(guide.spoken, isEmpty);
  });

  test('off-trail alerts can be turned off', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide, settings: const VoiceSettings(offTrailAlerts: false));
    coach.onState(at(0));
    coach.onState(at(100, status: TrailStatus.offTrail, off: 60));
    expect(guide.spoken.length, 1);
  });

  test('announces the remaining distance every 100 m when turned on', () {
    final guide = _FakeGuide();
    final coach = makeCoach(guide, settings: const VoiceSettings(announceEvery100: true));
    coach.onState(at(0));
    coach.onState(at(50));
    expect(guide.spoken.length, 1);
    coach.onState(at(120));
    expect(guide.spoken.last, contains('to go'));
  });
}
