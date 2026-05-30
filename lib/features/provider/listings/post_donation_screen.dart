import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/choose_recipient_screen.dart';

class PostDonationScreen extends StatefulWidget {
  const PostDonationScreen({super.key});

  @override
  State<PostDonationScreen> createState() => _PostDonationScreenState();
}

class _PostDonationScreenState extends State<PostDonationScreen> {
  Future<void> _selectTime(BuildContext context, bool isCooked) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: AppColors.white,
              onSurface: AppColors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColors.orange),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        int h = picked.hourOfPeriod;
        if (h == 0) h = 12;

        if (isCooked) {
          _cookedHour = h;
          _cookedMinute = picked.minute;
          _cookedIsAm = picked.period == DayPeriod.am;
        } else {
          _expiryHour = h;
          _expiryMinute = picked.minute;
          _expiryIsAm = picked.period == DayPeriod.am;
        }
      });
    }
  }

  final _mealNameController = TextEditingController();
  String? _mealType;
  String? _storageTemp;
  String? _quantity;
  int _cookedHour = 12;
  int _cookedMinute = 0;
  bool _cookedIsAm = true;
  int _expiryHour = 12;
  int _expiryMinute = 0;
  bool _expiryIsAm = false;

  final List<String> _mealTypes = [
    'Cooked Food',
    'Bread & Bakery',
    'Canned Food',
    'Pastries',
    'Fruits & Vegetables',
    'Other',
  ];

  final List<String> _storageTempOptions = [
    'Frozen (-18°C)',
    'Chilled (4°C)',
    'Cool (12°C)',
    'Ambient (22°C)',
  ];

  final List<String> _quantityOptions = [
    '1-5 packs',
    '5-10 packs',
    '10-20 packs',
    '20+ packs',
  ];

  @override
  void dispose() {
    _mealNameController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),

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
                    'Post Donation',
                    style: appText(
                      size: 40.sp,
                      color: AppColors.black,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                  const Spacer(),
                  SizedBox(width: 40.w),
                ],
              ),

              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Enter meal name',
                    style: appText(
                      size: 20.sp,
                      color: AppColors.black,
                      font: 'amiko',
                      weight: FontWeight.w700,
                    ),
                  ),
                  Icon(Icons.delete, color: AppColors.orange, size: 28.sp),
                ],
              ),
              SizedBox(height: 8.h),
              _buildTextField('', _mealNameController),

              SizedBox(height: 16.h),

              Text(
                'Choose meal type',
                style: appText(
                  size: 20.sp,
                  color: AppColors.black,
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 8.h),
              _buildDropdown(
                hint: '',
                value: _mealType,
                items: _mealTypes,
                onChanged: (val) => setState(() => _mealType = val),
              ),

              SizedBox(height: 16.h),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Storage temp',
                          style: appText(
                            size: 20.sp,
                            color: AppColors.black,
                            font: 'amiko',
                            weight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        _buildDropdown(
                          hint: '',
                          value: _storageTemp,
                          items: _storageTempOptions,
                          onChanged: (val) =>
                              setState(() => _storageTemp = val),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quantity',
                          style: appText(
                            size: 20.sp,
                            color: AppColors.black,
                            font: 'amiko',
                            weight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        _buildDropdown(
                          hint: '',
                          value: _quantity,
                          items: _quantityOptions,
                          onChanged: (val) => setState(() => _quantity = val),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              Row(
                children: [
                  Expanded(
                    child: _buildTimePicker(
                      label: 'Cooked time',
                      hour: _cookedHour,
                      minute: _cookedMinute,
                      isAm: _cookedIsAm,
                      onTap: () => _selectTime(context, true),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildTimePicker(
                      label: 'Expiry time',
                      hour: _expiryHour,
                      minute: _expiryMinute,
                      isAm: _expiryIsAm,
                      onTap: () => _selectTime(context, false),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              Text(
                'Image',
                style: appText(
                  size: 20.sp,
                  color: const Color(0xFF000000),
                  font: 'amiko',
                  weight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  _buildImageBox(),
                  SizedBox(width: 12.w),
                  _buildImageBox(),
                  SizedBox(width: 12.w),
                  _buildAddImageBox(),
                ],
              ),

              SizedBox(height: 16.h),

              // Gallery + Camera buttons
              Row(
                children: [
                  _buildImageButton(
                    'choose from gallery',
                    Icons.photo_library_outlined,
                  ),
                  SizedBox(width: 12.w),
                  _buildImageButton('Open camera', Icons.camera_alt_outlined),
                ],
              ),

              SizedBox(height: 45.h),

              Center(
                child: Container(
                  width: 300.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(50.r),
                    border: Border.all(color: AppColors.orange, width: 2.w),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChooseRecipientScreen(
                            mealName: _mealNameController.text,
                            mealType: _mealType ?? '',
                            quantity: _quantity ?? '',
                            storageTemp: _storageTemp ?? '',
                          ),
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
                      'Find match',
                      style: appText(
                        size: 45.sp,
                        color: AppColors.orange,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller) {
    return SizedBox(
      height: 48.h,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: AppColors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.orange, width: 1.5.w),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.orange, width: 1.5.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.orange, width: 2.w),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.orange, width: 1.5.w),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: appText(size: 16.sp, color: AppColors.black, font: 'amiko'),
          ),
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.orange,
            size: 28.sp,
          ),
          dropdownColor: AppColors.peach,
          borderRadius: BorderRadius.circular(12.r),
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: item != items.last
                          ? AppColors.orange.withValues(alpha: 0.3)
                          : Colors.transparent,
                      width: 1,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Text(
                  item,
                  style: appText(
                    size: 16.sp,
                    color: Colors.black,
                    font: 'amiko',
                    weight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildTimePicker({
    required String label,
    required int hour,
    required int minute,
    required bool isAm,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.orange,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: appText(
              size: 18.sp,
              color: AppColors.white,
              font: 'amiko',
              weight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTimeBox(hour.toString().padLeft(2, '0')),
                _buildTimeBox(minute.toString().padLeft(2, '0')),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: isAm ? AppColors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        'am',
                        style: appText(
                          size: 14.sp,
                          color: isAm ? AppColors.orange : AppColors.white,
                          font: 'amiko',
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: !isAm ? AppColors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        'pm',
                        style: appText(
                          size: 14.sp,
                          color: !isAm ? AppColors.orange : AppColors.white,
                          font: 'amiko',
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeBox(String value) {
    return Container(
      width: 45.w,
      height: 45.w,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text(
          value == '00' ? '' : value,
          style: appText(size: 20.sp, color: AppColors.black, font: 'amiko'),
        ),
      ),
    );
  }

  Widget _buildImageBox() {
    return Expanded(
      child: Container(
        height: 100.h,
        decoration: BoxDecoration(color: AppColors.peach),
      ),
    );
  }

  Widget _buildAddImageBox() {
    return Expanded(
      child: Container(
        height: 100.h,
        decoration: BoxDecoration(
          color: AppColors.peach,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          Icons.add,
          color: AppColors.white,
          size: 40.sp,
        ), // + أبيض كبير
      ),
    );
  }

  Widget _buildImageButton(String label, IconData icon) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          side: BorderSide(color: AppColors.orange, width: 1.5.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        icon: Icon(icon, color: AppColors.black, size: 20.sp),
        label: Text(
          label,
          style: appText(
            size: 14.sp,
            color: AppColors.black,
            font: 'amiko',
            weight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
