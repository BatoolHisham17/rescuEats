import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/feedback_screen.dart';

class ArrivedScreen extends StatelessWidget {
  const ArrivedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 40.h),

              //Top Title
              Text(
                'Arrived',
                style: appText(
                  size: 28.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 60.h),

              //Subtitle
              Text(
                'Donation Arrived !',
                style: appText(
                  size: 22.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 40.h),

              //Green Checkmark
              Container(
                width: 180.w,
                height: 180.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF1FB100),
                    width: 8.w,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.check,
                    color: const Color(0xFF1FB100),
                    size: 100.sp,
                  ),
                ),
              ),

              const Spacer(),

              //Share Feedback Button
              Container(
                width: 280.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FeedbackScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  child: Text(
                    'share feedback',
                    style: appText(
                      size: 22.sp,
                      color: AppColors.white,
                      font: 'amiko',
                      weight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              //Go Home Button
              Container(
                width: 280.w,
                height: 60.h,
                margin: EdgeInsets.only(bottom: 60.h),
                decoration: BoxDecoration(
                  color: AppColors.peach,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.orange, width: 1.w),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FeedbackScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  child: Text(
                    'GO HOME',
                    style: appText(
                      size: 22.sp,
                      color: AppColors.primary,
                      font: 'amiko',
                      weight: FontWeight.w700,
                    ),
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
