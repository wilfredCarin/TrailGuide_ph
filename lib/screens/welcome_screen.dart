import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_navigator.dart';
import '../widgets/app_button.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Icon(Icons.terrain, size: 64, color: AppColors.cream),
              const SizedBox(height: 16),
              const Text(
                'TrailGuide PH',
                style: TextStyle(fontSize: 38, fontWeight: FontWeight.w700, color: AppColors.cream),
              ),
              const SizedBox(height: 12),
              const Text(
                'Find your way up the trail, even with no signal.',
                style: TextStyle(fontSize: 18, height: 1.4, color: AppColors.cream),
              ),
              const Spacer(),
              AppButton(
                'Create account',
                background: AppColors.cream,
                foreground: AppColors.green,
                onPressed: () => AppNavigator.push(context, const SignupScreen()),
              ),
              const SizedBox(height: 12),
              AppButton(
                'Log in',
                background: Colors.transparent,
                foreground: AppColors.cream,
                outlined: true,
                onPressed: () => AppNavigator.push(context, const LoginScreen()),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () => AppNavigator.goHome(context),
                  child: const Text(
                    'Continue as guest',
                    style: TextStyle(color: AppColors.cream, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
