import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import 'community_tab.dart';
import 'dashboard_tab.dart';
import 'home_tab.dart';
import 'voice_tab.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  static const List<Widget> _tabs = [
    HomeTab(),
    DashboardTab(),
    CommunityTab(),
    VoiceTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _tabs[index]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.cream,
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Community'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}
