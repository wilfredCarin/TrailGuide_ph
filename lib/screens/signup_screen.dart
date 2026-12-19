import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../widgets/labeled_field.dart';
import '../widgets/terms_gated_button.dart';
import 'auth_form_screen.dart';

class SignupScreen extends AuthFormScreen {
  const SignupScreen({super.key});

  @override
  String get title => 'Create account';

  @override
  String get subtitle => 'Free to start. Offline maps and voice guide included.';

  @override
  List<Widget> buildFields(BuildContext context) => const [
        LabeledField('Name', 'Your name'),
        LabeledField('Email', 'you@example.com', keyboardType: TextInputType.emailAddress),
        LabeledField('Password', 'At least 8 characters', obscure: true),
      ];

  @override
  List<Widget> buildActions(BuildContext context) => [
        TermsGatedButton(
          termsText:
              'I agree to the Terms of Use and Privacy Policy. TrailGuide is a guide only; check conditions and use a local guide where required.',
          buttonLabel: 'Create account',
          onPressed: () => AppNavigator.goHome(context),
        ),
        const SizedBox(height: 12),
        const Text(
          'Your location is used on your phone for navigation. You choose what to share.',
          style: TextStyle(fontSize: 12, color: AppColors.muted, height: 1.4),
        ),
      ];
}
