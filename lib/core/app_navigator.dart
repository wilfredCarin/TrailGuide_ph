import 'package:flutter/material.dart';

import '../screens/main_shell.dart';

class AppNavigator {
  AppNavigator._();

  static void push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  static void goHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  static void back(BuildContext context) => Navigator.of(context).pop();
}
