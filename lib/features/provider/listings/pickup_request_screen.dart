import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/request_acceptance_screen.dart';

class PickupRequestScreen extends StatefulWidget {
  const PickupRequestScreen({super.key});

  @override
  State<PickupRequestScreen> createState() => _PickupRequestScreenState();
}

class _PickupRequestScreenState extends State<PickupRequestScreen> {
  int _selectedDeliveryMethod = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 16.h),

              //Custom AppBar
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.teal,
                      size: 24.sp,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Pickup Request',
                    style: appText(
                      size: 40.sp,
                      color: AppColors.black,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                  const Spacer(),
                  SizedBox(width: 24.w),
                ],
              ),

              SizedBox(height: 40.h),

              //Subtitle
              Text(
                'Choose how do you want\nto deliver your food',
                textAlign: TextAlign.center,
                style: appText(
                  size: 16.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ).copyWith(height: 1.5),
              ),

              SizedBox(height: 50.h),

              //Selection Cards
              _buildDeliveryOptionCard(
                index: 0,
                title: 'request volunteer driver pickup',
              ),
              SizedBox(height: 20.h),
              _buildDeliveryOptionCard(index: 1, title: 'SELF Donate'),

              const Spacer(),
              //Send Request Button
              Container(
                width: 260.w,
                height: 60.h,
                margin: EdgeInsets.only(bottom: 60.h),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RequestAcceptanceScreen(),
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
                    'Send Request',
                    style: appText(
                      size: 36.sp,
                      color: AppColors.white,
                      font: 'dongle',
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

  Widget _buildDeliveryOptionCard({required int index, required String title}) {
    final isSelected = _selectedDeliveryMethod == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDeliveryMethod = index;
        });
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.orange, width: 1.5.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: appText(
                  size: 16.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(width: 10.w),

            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: AppColors.peach,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: isSelected
                  ? Icon(Icons.check, color: AppColors.black, size: 26.sp)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
