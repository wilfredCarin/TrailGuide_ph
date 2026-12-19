import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_services.dart';
import '../widgets/app_button.dart';
import '../widgets/info_card.dart';
import '../widgets/section_heading.dart';
import 'list_tab.dart';

class CommunityTab extends ListTab {
  const CommunityTab({super.key});

  @override
  String get eyebrow => 'Community';

  @override
  String get title => 'Shared trails';

  @override
  List<Widget> buildItems(BuildContext context) {
    return [
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TRAILGUIDE PLUS',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1)),
            const SizedBox(height: 8),
            const Text(
              'Record your own trail and share it with other hikers',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, height: 1.25),
            ),
            const SizedBox(height: 8),
            const Text(
              'Also: unlimited offline maps and more coming. ₱[PRICE]/month',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            AppButton('Try Plus', background: AppColors.ink, onPressed: () {}),
          ],
        ),
      ),
      const SizedBox(height: 10),
      const SubHeading('Popular near you'),
      for (final trail in AppServices.trails.communityTrails())
        InfoCard.fromCommunity(trail),
    ];
  }
}
