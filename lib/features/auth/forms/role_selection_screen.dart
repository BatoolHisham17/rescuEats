import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';
import 'package:softwar_project/features/auth/forms/address_picker_screen.dart';
import 'package:softwar_project/core/constants/temp_user_data.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  int? _selectedIndex;

  final List<Map<String, String>> _roles = [
    {
      'image': 'assets/images/1.png',
      'title': 'Donor',
      'subtitle': 'Share excess food to help people in need',
    },
    {
      'image': 'assets/images/2.png',
      'title': 'Volunteer',
      'subtitle': 'Help deliver food to people in need',
    },
    {
      'image': 'assets/images/3.png',
      'title': 'Recipient',
      'subtitle': 'Receive donated food when in need',
    },
  ];

  Future<void> _onNext() async {
    if (_selectedIndex == null) {
      showCustomSnackBar(
        context,
        message: 'Please select a role first',
        isError: true,
      );
      return;
    }

    // احفظي مؤقتاً بس
    TempUserData.role = _roles[_selectedIndex!]['title']!;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddressPickerScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 41),

              // زر الرجوع
              Padding(
                padding: const EdgeInsets.only(left: 48),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 24,
                    color: AppColors.teal,
                  ),
                ),
              ),

              const SizedBox(height: 23),

              // العنوان
              Center(
                child: Text(
                  'Choose your role to get started!',
                  style: appText(
                    size: 38,
                    color: const Color(0xFF000000),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 70),
              // المستطيلات
              ...List.generate(_roles.length, (index) {
                final isSelected = _selectedIndex == index;
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: index < 2 ? 16 : 0),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedIndex = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 329,
                        height: 120,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.orange.withValues(alpha: 0.1)
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.orange,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            // الصورة كاملة جوا المستطيل
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Image.asset(
                                _roles[index]['image']!,
                                width: 100,
                                height: 100,
                                fit: BoxFit.contain,
                              ),
                            ),
                            // النصوص في المنتصف
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    _roles[index]['title']!,
                                    style: appText(
                                      size: 64,
                                      color: AppColors.orange,
                                      font: 'dongle',
                                      weight: FontWeight.w700,
                                    ).copyWith(height: 1),
                                  ),
                                  Text(
                                    _roles[index]['subtitle']!,
                                    textAlign: TextAlign.center,
                                    style: appText(
                                      size: 20,
                                      color: const Color(0xFF000000),
                                      font: 'dongle',
                                      weight: FontWeight.w700,
                                    ).copyWith(height: 1),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 24),

              // زر Next
              Center(
                child: Container(
                  width: 316,
                  height: 69,
                  margin: const EdgeInsets.only(bottom: 40),
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  child: ElevatedButton(
                    onPressed: _onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      'Next',
                      style: appText(
                        size: 64,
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
      ),
    );
  }
}
