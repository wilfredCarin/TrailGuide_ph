enum TrailStatus { waiting, onTrail, offTrail, arrived, error }

/// Everything the navigation screen needs to show.
class NavigationState {
  final TrailStatus status;
  final double remainingMeters;
  final double distanceFromRouteMeters;

  /// 0 at the start of the trail, 1 at the end.
  final double progress;

  /// Extra text, used for errors.
  final String? message;

  const NavigationState({
    required this.status,
    required this.remainingMeters,
    this.distanceFromRouteMeters = 0,
    this.progress = 0,
    this.message,
  });
}
