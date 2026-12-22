class VoiceOption {
  final String name;
  final String note;

  /// Language code used by text-to-speech, for example en-US or fil-PH.
  final String locale;

  /// Female voices get a slightly higher pitch, male voices a lower one.
  final bool female;

  const VoiceOption(
    this.name,
    this.note, {
    this.locale = 'en-US',
    this.female = true,
  });
}
