import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Base class for Log in and Sign up.
/// Subclasses only provide the title, subtitle, fields and actions.
abstract class AuthFormScreen extends StatelessWidget {
  const AuthFormScreen({super.key});

  String get title;
  String get subtitle;
  List<Widget> buildFields(BuildContext context);
  List<Widget> buildActions(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 20),
          ...buildFields(context),
          ...buildActions(context),
        ],
      ),
    );
  }
}
