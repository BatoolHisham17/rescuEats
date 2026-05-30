import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/core/constants/temp_user_data.dart';
import 'package:softwar_project/features/provider/dashboard/donor_dashboard.dart';

class CompletionScreen extends StatelessWidget {
  const CompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // دائرة الصح
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.secondary, width: 6),
                  ),
                  child: Icon(
                    Icons.check,
                    size: 150,
                    color: AppColors.secondary,
                  ),
                ),

                const SizedBox(height: 24),

                // you're all set!
                Text(
                  "You're all set!",
                  style: appText(
                    size: 40,
                    color: AppColors.black,
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),

                const SizedBox(height: 100),

                // زر Let's Start
                Center(
                  child: Container(
                    width: 316,
                    height: 69,
                    margin: const EdgeInsets.only(bottom: 40),
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        final role = TempUserData.role;

                        if (role == 'Donor') {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DonorDashboard(
                                username: TempUserData.username,
                                location: TempUserData.location,
                              ),
                            ),
                            (route) => false,
                          );
                        } else if (role == 'Volunteer') {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DonorDashboard(
                                username: TempUserData.username,
                                location: TempUserData.location,
                              ),
                            ),
                            (route) => false,
                          );
                        } else if (role == 'Recipient') {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DonorDashboard(
                                username: TempUserData.username,
                                location: TempUserData.location,
                              ),
                            ),
                            (route) => false,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: Text(
                        "Let's Start",
                        style: appText(
                          size: 64,
                          color: AppColors.white,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
