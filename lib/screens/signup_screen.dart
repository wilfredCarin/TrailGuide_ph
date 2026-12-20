import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../core/validators.dart';
import '../widgets/labeled_field.dart';
import '../widgets/terms_gated_button.dart';
import 'auth_form_screen.dart';

class SignupScreen extends AuthFormScreen {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends AuthFormState<SignupScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  String get title => 'Create account';

  @override
  String get subtitle => 'Free to start. Offline maps and voice guide included.';

  @override
  List<Widget> buildFields(BuildContext context) => [
        LabeledField(
          'Name',
          'Your name',
          controller: _name,
          textInputAction: TextInputAction.next,
          validator: (v) => Validators.required(v, 'name'),
        ),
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
          'At least 8 characters',
          controller: _password,
          obscure: true,
          textInputAction: TextInputAction.next,
          validator: Validators.newPassword,
        ),
        LabeledField(
          'Confirm password',
          'Type it again',
          controller: _confirm,
          obscure: true,
          validator: (v) => v == _password.text ? null : 'Passwords do not match',
        ),
      ];

  @override
  List<Widget> buildActions(BuildContext context) => [
        TermsGatedButton(
          termsText:
              'I agree to the Terms of Use and Privacy Policy. TrailGuide is a guide only; check conditions and use a local guide where required.',
          buttonLabel: 'Create account',
          // Phase 3 will replace this with a real sign-up call.
          onPressed: () {
            if (validate()) AppNavigator.goHome(context);
          },
        ),
        const SizedBox(height: 12),
        const Text(
          'Your location is used on your phone for navigation. You choose what to share.',
          style: TextStyle(fontSize: 12, color: AppColors.muted, height: 1.4),
        ),
      ];
}
