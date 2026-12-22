enum TurnDirection { left, right }

enum TurnSharpness { slight, normal, sharp }

/// One turn on the trail.
class Instruction {
  /// Distance from the start of the trail to the turn, in meters.
  final double atMeters;
  final TurnDirection direction;
  final TurnSharpness sharpness;

  const Instruction(this.atMeters, this.direction, this.sharpness);
}

/// The next turn ahead of the hiker.
class UpcomingTurn {
  final Instruction instruction;
  final double distanceMeters;

  const UpcomingTurn(this.instruction, this.distanceMeters);
}
