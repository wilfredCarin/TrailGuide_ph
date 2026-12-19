import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../core/app_services.dart';
import '../widgets/info_card.dart';
import '../widgets/section_heading.dart';
import 'list_tab.dart';
import 'trail_detail_screen.dart';

class HomeTab extends ListTab {
  const HomeTab({super.key});

  static const _filters = ['Nearby', 'Popular', 'Easy', 'Downloaded'];

  @override
  String get eyebrow => 'Hi, hiker';

  @override
  String get title => 'Where to next?';

  @override
  List<Widget> buildItems(BuildContext context) {
    final repo = AppServices.trails;
    final featured = repo.featuredTrail;

    return [
      TextField(
        decoration: InputDecoration(
          hintText: 'Search trails or places',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      const SizedBox(height: 14),
      Wrap(
        spacing: 8,
        children: [
          for (var i = 0; i < _filters.length; i++)
            ChoiceChip(
              label: Text(_filters[i]),
              selected: i == 0,
              showCheckmark: false,
              selectedColor: AppColors.green,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: i == 0 ? Colors.white : AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
              onSelected: (_) {},
            ),
        ],
      ),
      const SizedBox(height: 14),
      InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => AppNavigator.push(context, TrailDetailScreen(trail: featured)),
        child: Container(
          height: 150,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.green,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('FEATURED',
                  style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
              Text(featured.name,
                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
              Text(featured.summary, style: const TextStyle(color: Colors.white, fontSize: 14)),
            ],
          ),
        ),
      ),
      const SizedBox(height: 10),
      const SubHeading('Near you'),
      for (final trail in repo.nearbyTrails())
        InfoCard.fromTrail(
          trail,
          onTap: () => AppNavigator.push(context, TrailDetailScreen(trail: trail)),
        ),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFE3EDDD),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          '${repo.offlineMaps().length} offline maps ready for your next hike',
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    ];
  }
}
