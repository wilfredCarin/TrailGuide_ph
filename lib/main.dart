import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const TrailGuideApp());

class TrailGuideApp extends StatelessWidget {
  const TrailGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrailGuide PH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const WelcomeScreen(),
    );
  }
}
