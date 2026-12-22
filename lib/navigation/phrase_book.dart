import 'instruction.dart';

String capitalize(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);

/// The words the guide says, in one language.
abstract class PhraseBook {
  const PhraseBook();

  /// Picks the phrase book that matches a voice's language code.
  static PhraseBook forLocale(String locale) {
    final lower = locale.toLowerCase();
    return (lower.startsWith('fil') || lower.startsWith('tl'))
        ? const FilipinoPhrases()
        : const EnglishPhrases();
  }

  String distance(double meters);
  String turnName(Instruction instruction);
  String turnAhead(int meters, Instruction instruction);
  String turnNow(Instruction instruction);
  String start(String trailName, double remainingMeters);
  String offTrail(int meters);
  String backOnTrail();
  String arrived();
  String remaining(double meters);
}

class EnglishPhrases extends PhraseBook {
  const EnglishPhrases();

  @override
  String distance(double meters) => meters >= 1000
      ? '${(meters / 1000).toStringAsFixed(1)} kilometers'
      : '${meters.round()} meters';

  @override
  String turnName(Instruction i) {
    final left = i.direction == TurnDirection.left;
    switch (i.sharpness) {
      case TurnSharpness.slight:
        return left ? 'turn slightly left' : 'turn slightly right';
      case TurnSharpness.normal:
        return left ? 'turn left' : 'turn right';
      case TurnSharpness.sharp:
        return left ? 'make a sharp left' : 'make a sharp right';
    }
  }

  @override
  String turnAhead(int meters, Instruction i) => 'In $meters meters, ${turnName(i)}.';

  @override
  String turnNow(Instruction i) => '${capitalize(turnName(i))} now.';

  @override
  String start(String trailName, double remainingMeters) =>
      'Starting $trailName. ${distance(remainingMeters)} to go.';

  @override
  String offTrail(int meters) => 'You are off the trail. $meters meters away.';

  @override
  String backOnTrail() => 'You are back on the trail.';

  @override
  String arrived() => 'You have arrived.';

  @override
  String remaining(double meters) => '${distance(meters)} to go.';
}

/// Filipino wording. Please have a native speaker check it,
/// and change anything that sounds unnatural.
class FilipinoPhrases extends PhraseBook {
  const FilipinoPhrases();

  @override
  String distance(double meters) => meters >= 1000
      ? '${(meters / 1000).toStringAsFixed(1)} kilometro'
      : '${meters.round()} metro';

  @override
  String turnName(Instruction i) {
    final left = i.direction == TurnDirection.left;
    switch (i.sharpness) {
      case TurnSharpness.slight:
        return left ? 'bahagyang kumaliwa' : 'bahagyang kumanan';
      case TurnSharpness.normal:
        return left ? 'kumaliwa' : 'kumanan';
      case TurnSharpness.sharp:
        return left ? 'matalas na liko sa kaliwa' : 'matalas na liko sa kanan';
    }
  }

  @override
  String turnAhead(int meters, Instruction i) => 'Sa $meters metro, ${turnName(i)}.';

  @override
  String turnNow(Instruction i) => '${capitalize(turnName(i))} na.';

  @override
  String start(String trailName, double remainingMeters) =>
      'Simulan na natin ang $trailName. ${distance(remainingMeters)} ang layo.';

  @override
  String offTrail(int meters) => 'Wala ka na sa daan. $meters metro ang layo mo.';

  @override
  String backOnTrail() => 'Nasa tamang daan ka na ulit.';

  @override
  String arrived() => 'Narating mo na ang dulo.';

  @override
  String remaining(double meters) => '${distance(meters)} na lang.';
}
