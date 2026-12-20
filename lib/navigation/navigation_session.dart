import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/geo_point.dart';
import '../models/trail_route.dart';
import '../services/location_source.dart';
import 'navigation_state.dart';
import 'route_tracker.dart';

/// Listens to GPS positions and keeps a [NavigationState] up to date.
class NavigationSession {
  final TrailRoute route;
  final LocationSource source;

  /// Farther than this from the trail counts as off the trail.
  final double offTrailThresholdMeters;

  /// Closer than this to the end counts as arrived.
  final double arrivalThresholdMeters;

  final RouteTracker _tracker;
  late final ValueNotifier<NavigationState> state;
  StreamSubscription<GeoPoint>? _subscription;

  NavigationSession({
    required this.route,
    required this.source,
    this.offTrailThresholdMeters = 30,
    this.arrivalThresholdMeters = 15,
  }) : _tracker = RouteTracker(route) {
    state = ValueNotifier(NavigationState(
      status: TrailStatus.waiting,
      remainingMeters: route.lengthMeters,
    ));
  }

  void start() {
    _subscription?.cancel();
    _subscription = source.positions().listen(
      _onPosition,
      onError: (Object error) {
        state.value = NavigationState(
          status: TrailStatus.error,
          remainingMeters: state.value.remainingMeters,
          message: error.toString(),
        );
      },
    );
  }

  void stop() {
    _subscription?.cancel();
    _subscription = null;
  }

  void dispose() {
    stop();
    state.dispose();
  }

  void _onPosition(GeoPoint position) {
    final match = _tracker.match(position);
    final length = route.lengthMeters;

    final TrailStatus status;
    if (match.remainingMeters <= arrivalThresholdMeters) {
      status = TrailStatus.arrived;
    } else if (match.distanceFromRouteMeters > offTrailThresholdMeters) {
      status = TrailStatus.offTrail;
    } else {
      status = TrailStatus.onTrail;
    }

    state.value = NavigationState(
      status: status,
      remainingMeters: match.remainingMeters,
      distanceFromRouteMeters: match.distanceFromRouteMeters,
      progress: length == 0 ? 0 : (match.distanceAlongMeters / length).clamp(0.0, 1.0),
    );
  }
}
