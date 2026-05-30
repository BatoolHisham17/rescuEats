import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/post_donation_screen.dart';

class DonorDonatePage extends StatelessWidget {
  const DonorDonatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),

            // AppBar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Donate',
                      style: appText(
                        size: 40.sp,
                        color: const Color(0xFF1E1E1E),
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Title
            Text(
              'One meal can make a difference',
              style: appText(
                size: 32.sp,
                color: const Color(0xFF1E1E1E),
                font: 'dongle',
                weight: FontWeight.w700,
              ).copyWith(height: 1),
            ),

            SizedBox(height: 24.h),

            // Items
            Expanded(
              child: Center(
                child: Image.asset(
                  'assets/images/7.png',
                  width: 289.6875.w,
                  height: 515.h,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Post Donation Button
            Center(
              child: Container(
                width: 316.w,
                height: 69.h,
                margin: EdgeInsets.only(bottom: 24.h),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PostDonationScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                  child: Text(
                    'Post Donation',
                    style: appText(
                      size: 55.sp,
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
    );
  }
}
