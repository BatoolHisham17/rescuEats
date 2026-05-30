import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/hunger_spot_screen.dart';

class ChooseRecipientScreen extends StatefulWidget {
  final String mealName;
  final String mealType;
  final String quantity;
  final String storageTemp;

  const ChooseRecipientScreen({
    super.key,
    required this.mealName,
    required this.mealType,
    required this.quantity,
    required this.storageTemp,
  });

  @override
  State<ChooseRecipientScreen> createState() => _ChooseRecipientScreenState();
}

class _ChooseRecipientScreenState extends State<ChooseRecipientScreen> {
  int? _selectedIndex;

  final List<Map<String, dynamic>> _recipients = [
    {
      'need': 'need a 5 packs of cooked food',
      'name': 'Hope charity',
      'address': '44 Wallaby Way, Amman',
      'distance': '1 km',
      'capacity': 'high',
      'tagColor': Colors.red,
    },
    {
      'need': 'need a 10 packs of bread',
      'name': 'Salam charity',
      'address': '15 Zahran Way, Amman',
      'distance': '5 km',
      'capacity': 'med',
      'tagColor': AppColors.orange,
    },
    {
      'need': 'need a packs of food',
      'name': 'poor person',
      'address': '14 Shafa, Zarqa',
      'distance': '25 km',
      'capacity': 'med',
      'tagColor': AppColors.orange,
    },
    {
      'need': '',
      'name': 'JOY charity',
      'address': 'Amman',
      'distance': '27 km',
      'capacity': 'low',
      'tagColor': Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),

            // AppBar
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.teal,
                      size: 24.sp,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Find Match',
                  style: appText(
                    size: 45.sp,
                    color: const Color(0xFF1E1E1E),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
                const Spacer(),
                SizedBox(width: 40.w),
              ],
            ),

            SizedBox(height: 16.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'select nearby recipient who need help!',
                  style: appText(
                    size: 32.sp,
                    color: const Color(0xFF1E1E1E),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
              ),
            ),

            SizedBox(height: 12.h),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount: _recipients.length,
                itemBuilder: (context, index) {
                  final r = _recipients[index];
                  final isSelected = _selectedIndex == index;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedIndex = index),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 20.h),

                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.fromLTRB(
                              16.w,
                              16.h,
                              16.w,
                              16.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: AppColors.orange,
                                width: 1.5.w,
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (r['need'].isNotEmpty)
                                        Text(
                                          r['need'],
                                          style: appText(
                                            size: 24.sp,
                                            color: AppColors.black,
                                            font: 'dongle',
                                            weight: FontWeight.w700,
                                          ).copyWith(height: 1),
                                        ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        r['name'],
                                        style: appText(
                                          size: 24.sp,
                                          color: AppColors.orange,
                                          font: 'dongle',
                                          weight: FontWeight.w700,
                                        ).copyWith(height: 1),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        r['address'],
                                        style: appText(
                                          size: 14.sp,
                                          color: AppColors.primary,
                                          font: 'alata',
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      Text(
                                        'Distance: ${r['distance']}   capacity : ${r['capacity']}',
                                        style: appText(
                                          size: 20.sp,
                                          color: AppColors.darkBrown,
                                          font: 'dongle',
                                          weight: FontWeight.w700,
                                        ).copyWith(height: 1),
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  width: 38.w,
                                  height: 38.w,
                                  margin: EdgeInsets.only(
                                    right: 8.w,
                                    top: 10.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.peach,
                                    borderRadius: BorderRadius.circular(6.r),

                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.15,
                                        ),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: isSelected
                                      ? Icon(
                                          Icons.check,
                                          color: AppColors.black,
                                          size: 30.sp,
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),

                          Positioned(
                            top: -6.h,
                            right: -4.w,
                            child: Transform.rotate(
                              angle: 1.57,
                              child: Icon(
                                Icons.local_offer,
                                color: r['tagColor'],
                                size: 45.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // View Hungerspot Button
            Center(
              child: Container(
                width: 300.w,
                height: 60.h,
                margin: EdgeInsets.only(bottom: 60.h),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50.r),
                ),

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HungerSpotScreen(),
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
                    'View hungerspot',
                    style: appText(
                      size: 45.sp,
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
