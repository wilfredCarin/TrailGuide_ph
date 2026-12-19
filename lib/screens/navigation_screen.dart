import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../widgets/app_button.dart';
import '../widgets/trail_map.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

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
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  const Positioned.fill(child: TrailMap(dot: Offset(0.4, 0.55))),
                  Positioned(
                    left: 16,
                    right: 16,
                    top: 16,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.green,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.turn_left, size: 40, color: Colors.white),
                          SizedBox(width: 14),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('In 150 m',
                                  style: TextStyle(color: Colors.white, fontSize: 13)),
                              Text('Turn left at the fork',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700)),
                            ],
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
                      child: const Text('Offline · GPS active',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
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
                      _stat('0.7 km', 'to summit', CrossAxisAlignment.start),
                      _stat('14 min', 'estimated', CrossAxisAlignment.end),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton('Mute voice',
                            background: Colors.white, foreground: AppColors.ink, onPressed: () {}),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AppButton('Ask guide',
                            background: Colors.white, foreground: AppColors.ink, onPressed: () {}),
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
        ),
      ),
    );
  }
}
