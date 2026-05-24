import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/auth/forms/gateway_screen.dart';   
import 'package:softwar_project/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));
    final prefs = await SharedPreferences.getInstance();
    bool seenOnboarding = prefs.getBool('seen_onboarding') ?? false;

    if (!mounted) return;

    if (seenOnboarding) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const GatewayScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 350,
              height: 350,
            ),
            const SizedBox(height: 16),
            Text(
              'RescuEats',
              style: appText(
                size: 64,
                color: AppColors.secondary,
                font: 'crimson',
                weight: FontWeight.w600,
              ),
            ),
            Text(
              'Rescue. Redistribute. Repeat.',
              style: appText(
                size: 24,
                color: AppColors.primary,
                font: 'crimson',
                weight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}