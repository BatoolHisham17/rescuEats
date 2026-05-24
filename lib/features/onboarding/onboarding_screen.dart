import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/auth/forms/gateway_screen.dart';   
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;


  
  final List<Map<String, String>> _pages = [
    {
      'title': 'Donate With Ease',
      'image': 'assets/images/1.png',
      'description':
          '"When you choose to donate, you turn what you no longer need into something deeply needed, sharing your surplus with ease and giving a meal a second chance to matter."',
    },
    {
      'title': 'Volunteer with heart',
      'image': 'assets/images/2.png',
      'description':
          '"By volunteering, you become the bridge between giving and receiving, carrying food with care and making sure it reaches those who are waiting for it with hope."',
    },
    {
      'title': 'Receive with dignity',
      'image': 'assets/images/3.png',
      'description':
          '"As a recipient, you are welcomed with dignity, receiving meals not as charity but as care, ensuring that when you need support, it arrives with respect and humanity."',
    },
  ];

  void _goToNextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToGateway();
    }
  }

Future<void> _goToGateway() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('seen_onboarding', true);

  if (!mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const GatewayScreen()),
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // الصفحات
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: _pages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _pages[index]['title']!,
                        style: appText(
                          size: 36,
                          color: AppColors.teal,
                          font: 'dynapuff',
                          weight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      Image.asset(
                        _pages[index]['image']!,
                        width: 300,
                        height: 300,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        _pages[index]['description']!,
                        style: appText(
                          size: 16,
                          color: AppColors.primary,
                          font: 'crimson',
                          weight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),

            // زر Skip
            Positioned(
              top: 16,
              right: 16,
              child: TextButton(
                onPressed: _goToGateway,
                child: Text(
                  'Skip',
                  style: appText(
                    size: 30,
                    color: AppColors.primary,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // Bottom Navigation
            Positioned(
              bottom: 24,
              left: 24,
              right: 24,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Dots
                  Row(
                    children: List.generate(
                      3,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 6),
                        width: _currentPage == index ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppColors.teal
                              : AppColors.teal.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                  // Next أو Get Started
                  _currentPage == 2
                      ? ElevatedButton(
                          onPressed: _goToGateway,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Get Started',
                            style: appText(
                              size: 20,
                              color: AppColors.white,
                              weight: FontWeight.w600,
                            ),
                          ),
                        )
                      : IconButton(
                          onPressed: _goToNextPage,
                          icon: Icon(
                            Icons.chevron_right,
                            color: AppColors.teal,
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}