import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class SectionHeading extends StatelessWidget {
  final String eyebrow;
  final String title;

  const SectionHeading(this.eyebrow, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(eyebrow, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
          Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class SubHeading extends StatelessWidget {
  final String text;

  const SubHeading(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 10),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
    );
  }
}
