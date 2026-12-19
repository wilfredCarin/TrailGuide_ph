import 'package:flutter/material.dart';

import '../widgets/section_heading.dart';

/// Base class for tabs that show a heading and a scrolling list.
abstract class ListTab extends StatelessWidget {
  const ListTab({super.key});

  String get eyebrow;
  String get title;
  List<Widget> buildItems(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeading(eyebrow, title),
        ...buildItems(context),
      ],
    );
  }
}
