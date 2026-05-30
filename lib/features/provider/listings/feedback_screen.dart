import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/all_done_screen.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _feedbackController = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 16.h),

              //Custom AppBar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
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
                      'Feedback',
                      style: appText(
                        size: 32.sp,
                        color: AppColors.black,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                    const Spacer(),
                    SizedBox(width: 24.w),
                  ],
                ),
              ),

              SizedBox(height: 30.h),

              //Feedback Form Card
              Container(
                margin: EdgeInsets.symmetric(horizontal: 24.w),
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.orange.withValues(alpha: 0.6),
                    width: 1.w,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name Input
                    Text(
                      'Enter your name',
                      style: appText(
                        size: 14.sp,
                        color: AppColors.black,
                        font: 'amiko',
                        weight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    SizedBox(
                      height: 40.h,
                      child: TextField(
                        controller: _nameController,
                        decoration: _buildInputDecoration(),
                        style: appText(
                          size: 14.sp,
                          color: AppColors.black,
                          font: 'amiko',
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Interactive Star Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _rating = index + 1;
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: Icon(
                              index < _rating ? Icons.star : Icons.star_border,
                              color: const Color(0xFFFFC107),
                              size: 40.sp,
                            ),
                          ),
                        );
                      }),
                    ),

                    SizedBox(height: 24.h),

                    // Feedback Message Input
                    TextField(
                      controller: _feedbackController,
                      maxLines: 7,
                      decoration: _buildInputDecoration(),
                      style: appText(
                        size: 14.sp,
                        color: AppColors.black,
                        font: 'amiko',
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 300.h),

              //Submit Button
              Container(
                width: 300.w,
                height: 60.h,
                margin: EdgeInsets.only(bottom: 60.h),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50.r),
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
                    if (_rating == 0) {
                      showCustomSnackBar(
                        context,
                        message: 'Please select a star rating first!',
                        isError: true,
                      );
                      return;
                    }
                    if (_feedbackController.text.trim().isEmpty) {
                      showCustomSnackBar(
                        context,
                        message:
                            'Please write your feedback before submitting.',
                        isError: true,
                      );
                      return;
                    }

                    showCustomSnackBar(
                      context,
                      message:
                          'Thank you ${_nameController.text.isNotEmpty ? _nameController.text : ''}! Your feedback has been submitted successfully.',
                      isError: false,
                    );

                    setState(() {
                      _rating = 0;
                      _nameController.clear();
                      _feedbackController.clear();
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AllDoneScreen()),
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
                    'submit feedback',
                    style: appText(
                      size: 40.sp,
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

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: AppColors.orange.withValues(alpha: 0.5),
          width: 1.w,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: AppColors.orange, width: 1.5.w),
      ),
    );
  }
}
