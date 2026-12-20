import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Base class for Log in and Sign up.
/// The widget is a plain StatefulWidget; the shared page layout and
/// form checking live in [AuthFormState].
abstract class AuthFormScreen extends StatefulWidget {
  const AuthFormScreen({super.key});
}

/// Subclasses provide the title, subtitle, fields and actions.
abstract class AuthFormState<T extends AuthFormScreen> extends State<T> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String get title;
  String get subtitle;
  List<Widget> buildFields(BuildContext context);
  List<Widget> buildActions(BuildContext context);

  /// True when every field passes its check.
  bool validate() => formKey.currentState?.validate() ?? false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: ListView(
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
      ),
    );
  }
}
