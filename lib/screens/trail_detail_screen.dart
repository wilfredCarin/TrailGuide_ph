import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../models/trail.dart';
import '../widgets/app_button.dart';
import '../widgets/info_chip.dart';
import '../widgets/trail_map.dart';
import 'navigation_screen.dart';

class TrailDetailScreen extends StatelessWidget {
  final Trail trail;

  const TrailDetailScreen({super.key, required this.trail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trail')),
      body: ListView(
        children: [
          const TrailMap(height: 260),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(trail.area, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                Text(trail.name,
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    InfoChip(trail.difficulty),
                    InfoChip(trail.distanceLabel),
                    if (trail.minutesUp > 0) InfoChip('~${trail.minutesUp} min up'),
                    const InfoChip('Guide fee may apply'),
                  ],
                ),
                if (trail.description.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(trail.description, style: const TextStyle(fontSize: 15, height: 1.5)),
                ],
                if (trail.mapSizeMb > 0) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Offline map',
                                  style: TextStyle(fontWeight: FontWeight.w700)),
                              Text('${trail.area} · ${trail.mapSizeMb} MB',
                                  style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                            ],
                          ),
                        ),
                        FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: AppColors.green),
                          onPressed: () {},
                          child: const Text('Download'),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                AppButton(
                  'Start hike with voice guide',
                  onPressed: () => AppNavigator.push(context, NavigationScreen(trail: trail)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
