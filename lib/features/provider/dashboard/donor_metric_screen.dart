import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/features/provider/listings/donor_donate_page.dart';

class DonorMetricScreen extends StatelessWidget {
  const DonorMetricScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // AppBar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Donor Metric',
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
              // Impact
              Text(
                'Impact',
                style: appText(
                  size: 32,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              SizedBox(height: 15.h),

              // Impact Cards Grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                childAspectRatio: 175 / 100,
                children: [
                  _buildImpactCard(
                    title: 'CO2 Prevented',
                    value: '385 kg',
                    icon: Icons.cloud_outlined,
                  ),
                  _buildImpactCard(
                    title: 'Water Saved',
                    value: '50,000L',
                    icon: Icons.water_drop_outlined,
                  ),
                  _buildImpactCard(
                    title: 'Money Saved',
                    value: '460.00\$',
                    icon: Icons.attach_money,
                  ),
                  _buildImpactCard(
                    title: 'Social effect',
                    value: '80+ meals',
                    icon: Icons.restaurant_outlined,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Dashboard
              Text(
                'Dashboard',
                style: appText(
                  size: 32,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              const SizedBox(height: 5),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.lightOrange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Doners',
                      style: appText(
                        size: 16,
                        color: const Color(0xFF1E1E1E),
                        font: 'donegal',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                    const SizedBox(height: 12),
                    _buildTopDonorRow(
                      emoji: '🥇',
                      name: 'Golden Donor',
                      donations: '200 Donations',
                      amount: '1500.00\$',
                    ),
                    _buildTopDonorRow(
                      emoji: '🥈',
                      name: 'Silver Donor',
                      donations: '120 Donations',
                      amount: '900.00\$',
                    ),
                    _buildTopDonorRow(
                      emoji: '🥉',
                      name: 'Bronze Donor',
                      donations: '90 Donations',
                      amount: '550.00\$',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Reviews
              Text(
                'Reviews',
                style: appText(
                  size: 32,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              const SizedBox(height: 8),

              Column(
                children: [
                  _buildReviewCard(
                    name: 'Sarah M.',
                    review: 'Amazing platform! So easy to donate food.',
                    stars: 5,
                    color: AppColors.teal,
                  ),
                  const SizedBox(height: 10),
                  _buildReviewCard(
                    name: 'Ahmed K.',
                    review: 'Great initiative, helped many families.',
                    stars: 4,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 10),
                  _buildReviewCard(
                    name: 'Lina R.',
                    review: 'Very smooth experience from start to finish!',
                    stars: 5,
                    color: AppColors.orange,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Center(
                child: Container(
                  width: 306,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: ElevatedButton(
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
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'DONATE NOW',
                          style: appText(
                            size: 45,
                            color: AppColors.white,
                            font: 'dongle',
                            weight: FontWeight.w700,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReviewCard({
    required String name,
    required String review,
    required int stars,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.orange, width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 20,
            child: Text(
              name[0],
              style: appText(
                size: 18,
                color: AppColors.white,
                font: 'dongle',
                weight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: appText(
                        size: 20,
                        color: const Color(0xFF1E1E1E),
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                    Row(
                      children: List.generate(
                        stars,
                        (i) => const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  review,
                  style: appText(size: 14, color: Colors.grey, font: 'alata'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImpactCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary, width: 2.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: appText(
              size: 30.sp,
              color: AppColors.darkBrown,
              font: 'dongle',
            ),
          ),
          Row(
            children: [
              Icon(icon, color: AppColors.orange, size: 30.w),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  value,
                  style: appText(
                    size: 30.sp,
                    color: AppColors.black,
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopDonorRow({
    required String emoji,
    required String name,
    required String donations,
    required String amount,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: appText(
                  size: 24,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              Text(
                donations,
                style: appText(size: 13, color: Colors.grey, font: 'donegal'),
              ),
            ],
          ),
          const Spacer(),
          Text(
            amount,
            style: appText(
              size: 15,
              color: const Color(0xFF1E1E1E),
              font: 'donegal',
              weight: FontWeight.w700,
            ).copyWith(height: 1),
          ),
        ],
      ),
    );
  }
}
