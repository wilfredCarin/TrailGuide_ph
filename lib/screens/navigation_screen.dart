import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../core/app_services.dart';
import '../navigation/navigation_session.dart';
import '../navigation/navigation_state.dart';
import '../widgets/app_button.dart';
import '../widgets/trail_map.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _BannerInfo {
  final IconData icon;
  final String small;
  final String big;
  final Color color;

  const _BannerInfo(this.icon, this.small, this.big, this.color);
}

class _NavigationScreenState extends State<NavigationScreen> {
  /// Used for the time estimate. About 1 m/s is a normal uphill pace.
  static const double _walkingPaceMetersPerSecond = 1.0;

  late final NavigationSession _session;

  @override
  void initState() {
    super.initState();
    final repo = AppServices.trails;
    final route = repo.routeFor(repo.featuredTrail);
    _session = NavigationSession(route: route, source: AppServices.locationFor(route));
    _session.start();
  }

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  String _distanceLabel(double meters) => meters >= 1000
      ? '${(meters / 1000).toStringAsFixed(1)} km'
      : '${meters.round()} m';

  String _minutesLabel(double meters) {
    final minutes = (meters / _walkingPaceMetersPerSecond / 60).ceil();
    return '$minutes min';
  }

  _BannerInfo _bannerFor(NavigationState s) {
    switch (s.status) {
      case TrailStatus.waiting:
        return const _BannerInfo(
            Icons.gps_not_fixed, 'Looking for GPS', 'Waiting for your location', AppColors.green);
      case TrailStatus.onTrail:
        // Turn-by-turn wording arrives in the next step.
        return const _BannerInfo(
            Icons.arrow_upward, 'On the trail', 'Keep following the trail', AppColors.green);
      case TrailStatus.offTrail:
        return _BannerInfo(Icons.warning_amber_rounded, 'Off the trail',
            '${s.distanceFromRouteMeters.round()} m from the trail', AppColors.rust);
      case TrailStatus.arrived:
        return const _BannerInfo(Icons.flag, 'You have arrived', 'End of the route', AppColors.green);
      case TrailStatus.error:
        return _BannerInfo(
            Icons.location_off, 'Location problem', s.message ?? 'Location unavailable', AppColors.rust);
    }
  }

  Widget _stat(String value, String label, CrossAxisAlignment align) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
        Text(label, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder<NavigationState>(
          valueListenable: _session.state,
          builder: (context, s, _) {
            final banner = _bannerFor(s);
            return Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: TrailMap(
                          progress: s.progress,
                          offTrail: s.status == TrailStatus.offTrail,
                        ),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        top: 16,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: banner.color,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              Icon(banner.icon, size: 40, color: Colors.white),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(banner.small,
                                        style: const TextStyle(color: Colors.white, fontSize: 13)),
                                    Text(banner.big,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        top: 100,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            AppServices.useSimulatedGps ? 'Simulated GPS' : 'GPS active',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _stat(_distanceLabel(s.remainingMeters), 'to the end', CrossAxisAlignment.start),
                          _stat(_minutesLabel(s.remainingMeters), 'estimated', CrossAxisAlignment.end),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: AppButton('Mute voice',
                                background: Colors.white,
                                foreground: AppColors.ink,
                                onPressed: () {}),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: AppButton('Ask guide',
                                background: Colors.white,
                                foreground: AppColors.ink,
                                onPressed: () {}),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AppButton('End hike',
                          background: AppColors.rust,
                          onPressed: () => AppNavigator.back(context)),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
