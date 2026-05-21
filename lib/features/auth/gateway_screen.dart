import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/auth/login_screen.dart';
import 'package:softwar_project/features/auth/role_selection_screen.dart';

class GatewayScreen extends StatelessWidget {
  const GatewayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to RescuEats.',
              style: appText(
                size: 28,
                color: AppColors.teal,
                font: 'dynapuff',
                weight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 24),
            Image.asset(
              'assets/images/4.png',
              width: 300,
              height: 300,
            ),
            const SizedBox(height: 32),

            // زر Login
            SizedBox(
              width: 300,
              height: 65,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.orange,
                  side: BorderSide(color: AppColors.primary, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  
                ),
                child: Text(
                  'Login',
                  style: appText(
                    size: 64,
                    color: AppColors.white,
                    font: 'dongle',
                  ).copyWith(height: 1),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // زر Sign Up
            SizedBox(
              width: 300,
              height: 65,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const RoleSelectionScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                   side: BorderSide(color: AppColors.orange, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  'Sign up',
                  style: appText(
                    size: 64,
                    color: AppColors.orange,
                    font: 'dongle',
                  ).copyWith(height: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}