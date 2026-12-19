import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/trail.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String trailing;
  final VoidCallback? onTap;

  const InfoCard(
    this.title,
    this.subtitle,
    this.trailing, {
    super.key,
    this.onTap,
  });

  InfoCard.fromTrail(Trail trail, {super.key, this.onTap})
      : title = trail.name,
        subtitle = trail.summary,
        trailing = trail.actionLabel;

  InfoCard.fromCommunity(CommunityTrail trail, {super.key, this.onTap})
      : title = trail.name,
        subtitle = trail.authorLabel,
        trailing = trail.hikesLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(subtitle, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                    ],
                  ),
                ),
                Text(
                  trailing,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.green,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
