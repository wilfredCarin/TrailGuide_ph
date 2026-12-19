import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_services.dart';
import '../widgets/info_card.dart';
import '../widgets/section_heading.dart';
import 'list_tab.dart';

class DashboardTab extends ListTab {
  const DashboardTab({super.key});

  static const int _storageCapacityMb = 350;

  @override
  String get eyebrow => 'Your dashboard';

  @override
  String get title => 'My hikes';

  Widget _stat(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          ],
        ),
      ),
    );
  }

  @override
  List<Widget> buildItems(BuildContext context) {
    final repo = AppServices.trails;
    final stats = repo.hikeStats();
    final maps = repo.offlineMaps();
    final usedMb = maps.fold<int>(0, (sum, m) => sum + m.sizeMb);

    return [
      Row(
        children: [
          _stat('${stats.hikes}', 'hikes'),
          _stat(stats.distanceLabel, 'distance'),
          _stat(stats.climbedLabel, 'climbed'),
        ],
      ),
      const SizedBox(height: 10),
      const SubHeading('Last hike'),
      InfoCard(stats.lastHikeName, stats.lastHikeInfo, 'View'),
      const SubHeading('Offline maps'),
      for (final m in maps) InfoCard(m.name, m.sizeLabel, 'Update'),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Storage used',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                Text('$usedMb MB',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: usedMb / _storageCapacityMb,
              color: AppColors.green,
              backgroundColor: AppColors.mapGreen,
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Text(
          'TrailGuide Plus: record and share your own trails',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    ];
  }
}
