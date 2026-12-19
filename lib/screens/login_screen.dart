import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../widgets/app_button.dart';
import '../widgets/labeled_field.dart';
import 'auth_form_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends AuthFormScreen {
  const LoginScreen({super.key});

  @override
  String get title => 'Welcome back';

  @override
  String get subtitle => 'Log in to see your saved trails and offline maps.';

  @override
  List<Widget> buildFields(BuildContext context) => const [
        LabeledField('Email', 'you@example.com', keyboardType: TextInputType.emailAddress),
        LabeledField('Password', 'Your password', obscure: true),
      ];

  @override
  List<Widget> buildActions(BuildContext context) => [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(onPressed: () {}, child: const Text('Forgot password?')),
        ),
        AppButton('Log in', onPressed: () => AppNavigator.goHome(context)),
        const SizedBox(height: 14),
        const Center(child: Text('or', style: TextStyle(color: AppColors.muted))),
        const SizedBox(height: 14),
        AppButton(
          'Continue with Google',
          background: Colors.white,
          foreground: AppColors.ink,
          outlined: true,
          onPressed: () {},
        ),
        const SizedBox(height: 24),
        Center(
          child: TextButton(
            onPressed: () => AppNavigator.push(context, const SignupScreen()),
            child: const Text('New here? Create account'),
          ),
        ),
      ];
}
