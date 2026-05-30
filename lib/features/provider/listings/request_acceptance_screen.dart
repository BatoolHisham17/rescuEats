import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/confirmation_screen.dart';

class RequestAcceptanceScreen extends StatefulWidget {
  const RequestAcceptanceScreen({super.key});

  @override
  State<RequestAcceptanceScreen> createState() =>
      _RequestAcceptanceScreenState();
}

class _RequestAcceptanceScreenState extends State<RequestAcceptanceScreen> {
  int _seconds = 120;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() => _seconds--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _timeDisplay {
    final minutes = _seconds ~/ 60;
    final secs = _seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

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
                  'Request Acceptance',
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

            const Spacer(),

            // Countdown
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 160.w,
                  height: 160.h,
                  child: CircularProgressIndicator(
                    value: _seconds / 120,
                    strokeWidth: 8,
                    backgroundColor: AppColors.lightBackground,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.orange),
                  ),
                ),
                Text(
                  _timeDisplay,
                  style: appText(
                    size: 36.sp,
                    color: AppColors.primary,
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            Text(
              'your request has been accepted !',
              style: appText(
                size: 18.sp,
                color: const Color(0xFF1E1E1E),
                font: 'dongle',
                weight: FontWeight.w700,
              ).copyWith(height: 1),
            ),

            SizedBox(height: 24.h),

            // Driver Details Box
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.orange, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Driver details',
                      style: appText(
                        size: 18.sp,
                        color: const Color(0xFF1E1E1E),
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.primary,
                          radius: 20.r,
                          child: Text('A',
                              style: appText(
                                  size: 18.sp,
                                  color: AppColors.white,
                                  font: 'dongle')),
                        ),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Ahmed Hassan',
                                style: appText(
                                  size: 16.sp,
                                  color: const Color(0xFF1E1E1E),
                                  font: 'dongle',
                                  weight: FontWeight.w700,
                                ).copyWith(height: 1)),
                            Text('Volunteer Driver',
                                style: appText(
                                  size: 14.sp,
                                  color: Colors.grey,
                                  font: 'alata',
                                )),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ConfirmationScreen(),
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
                        'Send Request Again',
                        style: appText(
                          size: 20.sp,
                          color: AppColors.white,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    width: double.infinity,
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(color: AppColors.orange, width: 2),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ConfirmationScreen(),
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
                        'Confirm Donation',
                        style: appText(
                          size: 20.sp,
                          color: AppColors.orange,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}