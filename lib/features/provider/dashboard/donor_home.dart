import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/features/provider/listings/donor_donate_page.dart';

// إلى
class DonorHome extends StatefulWidget {
  final String location;
  final String username;
  final VoidCallback onMenuTap;

  const DonorHome({
    super.key,
    required this.location,
    required this.username,
    required this.onMenuTap,
  });

  @override
  State<DonorHome> createState() => _DonorHomeState();
}

class _DonorHomeState extends State<DonorHome> {
  // Mock Data هنا
  final List<Map<String, String>> _recentDonations = const [
    {
      'title': '20 packs of sliced white bread',
      'recipient': 'Delivered to hope charity',
      'date': '31 May',
    },
    {
      'title': '15 boxes of assorted pastries',
      'recipient': 'Delivered to Salam charity',
      'date': '4 June',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),

              // AppBar Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 40.w),
                  const Spacer(),
                  Icon(
                    Icons.notifications_outlined,
                    color: AppColors.primary,
                    size: 35.w,
                  ),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: widget.onMenuTap,
                    child: CircleAvatar(
                      backgroundColor: AppColors.primary,
                      radius: 20.r,
                      child: Text(
                        widget.username.isNotEmpty
                            ? widget.username[0].toUpperCase()
                            : 'D',
                        style: appText(
                          size: 20.sp,
                          color: AppColors.white,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              // Hello Doner
              Text(
                'Hello Doner :)',
                style: appText(
                  size: 48.sp,
                  color: const Color(0xFF000000),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),

              SizedBox(height: 4.h),

              // Location
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    color: AppColors.orange,
                    size: 20.w,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '42 Wallaby Way, Amman',
                    style: appText(
                      size: 16.sp,
                      color: AppColors.primary,
                      font: 'amiko',
                      weight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              // Search Bar
              Container(
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: AppColors.primary, width: 2.w),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for recipient',
                    hintStyle: appText(
                      size: 16.sp,
                      color: const Color(0x6E000000),
                      font: 'amiko',
                    ),
                    prefixIcon: Icon(Icons.search, color: Colors.orange),
                    suffixIcon: Icon(
                      Icons.mic_outlined,
                      color: AppColors.orange,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 4.h),
                  ),
                ),
              ),

              SizedBox(height: 15.h),

              // Impact Summary
              Text(
                'Impact summary',
                style: appText(
                  size: 32.sp,
                  color: const Color(0xFF000000),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              SizedBox(height: 4.h),
              Container(
                height: 50.h,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: AppColors.primary, width: 2.w),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.celebration,
                      color: AppColors.orange,
                      size: 24.sp,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        '20 meals donated from you this year !!',
                        style: appText(
                          size: 16.sp,
                          color: const Color(0xFF000000),
                          font: 'amiko',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15.h),

              // Eco Impact
              Text(
                'Eco Impact',
                style: appText(
                  size: 32.sp,
                  color: const Color(0xFF000000),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Expanded(
                    child: _buildEcoCard(
                      title: 'CO2 Prevented',
                      value: '385 kg',
                      icon: Icons.cloud_outlined,
                      label: 'CO₂',
                    ),
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: _buildEcoCard(
                      title: 'Water Saved',
                      value: '50,000L',
                      icon: Icons.water_drop_outlined,
                      label: '💧',
                      isEmoji: true,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 15.h),

              // Recent Donations
              Text(
                'Recent Donations',
                style: appText(
                  size: 32.sp,
                  color: const Color(0xFF000000),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              SizedBox(height: 4.h),
              ..._recentDonations.map(
                (donation) => _buildDonationCard(donation),
              ),

              SizedBox(height: 15.h),

              Center(
                child: Container(
                  width: 316.w,
                  height: 69.h,
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DonorDonatePage(),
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
                    icon: Icon(Icons.add, color: Colors.white, size: 28.sp),
                    label: Text(
                      'Add Donations',
                      style: appText(
                        size: 48.sp,
                        color: AppColors.white,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 15.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEcoCard({
    required String title,
    required String value,
    required IconData icon,
    required String label,
    bool isEmoji = false,
  }) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary, width: 1.5.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: appText(
              size: 30.sp,
              color: AppColors.darkBrown,
              font: 'dongle',
              weight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              isEmoji
                  ? Text(label, style: TextStyle(fontSize: 24.sp))
                  : Icon(icon, color: AppColors.primary, size: 50.sp),

              SizedBox(width: 8.w),
              Text(
                value,
                style: appText(
                  size: 36.sp,
                  color: AppColors.black,
                  font: 'dongle',
                  weight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDonationCard(Map<String, String> donation) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.primary, width: 1.5.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  donation['title']!,
                  style: appText(
                    size: 18.sp,
                    color: const Color(0xFF000000),
                    font: 'amiko',
                    weight: FontWeight.w700,
                  ),
                ),
                Text(
                  donation['recipient']!,
                  style: appText(
                    size: 16.sp,
                    color: Colors.black,
                    font: 'amiko',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            donation['date']!,
            style: appText(size: 16.sp, color: Colors.black, font: 'amiko'),
          ),
        ],
      ),
    );
  }
}
