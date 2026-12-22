class VoiceSettings {
  final int voiceIndex;
  final double speed;
  final bool offTrailAlerts;
  final bool announceEvery100;
  final bool vibrateOnTurns;

  const VoiceSettings({
    this.voiceIndex = 0,
    this.speed = 1.0,
    this.offTrailAlerts = true,
    this.announceEvery100 = false,
    this.vibrateOnTurns = true,
  });

  VoiceSettings copyWith({
    int? voiceIndex,
    double? speed,
    bool? offTrailAlerts,
    bool? announceEvery100,
    bool? vibrateOnTurns,
  }) {
    return VoiceSettings(
      voiceIndex: voiceIndex ?? this.voiceIndex,
      speed: speed ?? this.speed,
      offTrailAlerts: offTrailAlerts ?? this.offTrailAlerts,
      announceEvery100: announceEvery100 ?? this.announceEvery100,
      vibrateOnTurns: vibrateOnTurns ?? this.vibrateOnTurns,
    );
  }
}
