import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../core/validators.dart';
import '../widgets/app_button.dart';
import '../widgets/labeled_field.dart';
import 'auth_form_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends AuthFormScreen {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends AuthFormState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  String get title => 'Welcome back';

  @override
  String get subtitle => 'Log in to see your saved trails and offline maps.';

  @override
  List<Widget> buildFields(BuildContext context) => [
        LabeledField(
          'Email',
          'you@example.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          validator: Validators.email,
        ),
        LabeledField(
          'Password',
          'Your password',
          controller: _password,
          obscure: true,
          validator: Validators.loginPassword,
        ),
      ];

  @override
  List<Widget> buildActions(BuildContext context) => [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(onPressed: () {}, child: const Text('Forgot password?')),
        ),
        // Phase 3 will replace this with a real login call.
        AppButton('Log in', onPressed: () {
          if (validate()) AppNavigator.goHome(context);
        }),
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
