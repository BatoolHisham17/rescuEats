import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/tracking_screen.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, 
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 30.h),
              
              Text(
                'confirmation',
                style: appText(
                  size: 24.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),
              
              const Spacer(flex: 2), 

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

              SizedBox(height: 40.h),

              Text(
                'you\'re all done !',
                style: appText(
                  size: 20.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),

              const Spacer(flex: 3), 
              Container(
                width: 280.w,
                height: 60.h,
                margin: EdgeInsets.only(bottom: 60.h),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50.r),
                  border: Border.all(
                    color: AppColors.primary, 
                    width: 1.5.w,
                  ),
                ),
                child: ElevatedButton(
                  onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TrackingScreen()),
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
                    'track driver',
                    style: appText(
                      size: 24.sp,
                      color: AppColors.white,
                      font: 'amiko',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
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