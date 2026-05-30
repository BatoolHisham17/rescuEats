import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/arrived_screen.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  final List<Map<String, dynamic>> _steps = const [
    {'label': 'Request Sent to Volunteer', 'time': '12:34 PM', 'done': true},
    {'label': 'Volunteer accepted your Request', 'time': '12:35 PM', 'done': true},
    {'label': 'Volunteer on the Way', 'time': '01:01 PM', 'done': true},
    {'label': 'Food Picked up from you', 'time': '01:01 PM', 'done': true},
    {'label': 'On the Way to the recipient', 'time': '01:16 PM', 'done': false},
    {'label': 'Food delivered to the Recipient', 'time': '01:24 PM', 'done': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),

            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: Icon(Icons.arrow_back_ios,
                        color: AppColors.primary, size: 24.sp),
                  ),
                ),
                const Spacer(),
                Text(
                  'tracking',
                  style: appText(
                    size: 24.sp,
                    color: const Color(0xFF1E1E1E),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
                const Spacer(),
                SizedBox(width: 40.w),
              ],
            ),

            SizedBox(height: 24.h),

            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: AppColors.orange, width: 1.5),
                  ),
                  child: ListView.builder(
                    itemCount: _steps.length,
                    itemBuilder: (context, index) {
                      final step = _steps[index];
                      final isLast = index == _steps.length - 1;
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Container(
                                width: 28.w,
                                height: 28.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: step['done']
                                      ? AppColors.orange
                                      : AppColors.lightBackground,
                                  border: Border.all(
                                    color: AppColors.orange,
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  _getStepIcon(index),
                                  size: 14.sp,
                                  color: step['done']
                                      ? AppColors.white
                                      : AppColors.orange,
                                ),
                              ),
                              if (!isLast)
                                Container(
                                  width: 2.w,
                                  height: 40.h,
                                  color: AppColors.orange
                                      .withValues(alpha: 0.4),
                                ),
                            ],
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(top: 4.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step['label'],
                                    style: appText(
                                      size: 14.sp,
                                      color: const Color(0xFF1E1E1E),
                                      font: 'dongle',
                                      weight: FontWeight.w700,
                                    ).copyWith(height: 1),
                                  ),
                                  SizedBox(height: 2.h),
                                  Row(
                                    children: [
                                      Icon(Icons.access_time,
                                          size: 12.sp, color: Colors.grey),
                                      SizedBox(width: 4.w),
                                      Text(
                                        step['time'],
                                        style: appText(
                                          size: 12.sp,
                                          color: Colors.grey,
                                          font: 'alata',
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12.h),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            Container(
              width: 306.w,
              height: 56.h,
              margin: EdgeInsets.only(bottom: 32.h),
              decoration: BoxDecoration(
                color: AppColors.orange,
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ArrivedScreen()),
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
                  'Arrived',
                  style: appText(
                    size: 22.sp,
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
    );
  }

  IconData _getStepIcon(int index) {
    switch (index) {
      case 0: return Icons.send;
      case 1: return Icons.check_circle_outline;
      case 2: return Icons.directions_bike;
      case 3: return Icons.lunch_dining;
      case 4: return Icons.local_shipping;
      case 5: return Icons.home;
      default: return Icons.circle;
    }
  }
}