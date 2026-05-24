import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';
import 'package:softwar_project/features/auth/forms/address_picker_screen.dart';


class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  int? _selectedIndex;

  final List<Map<String, String>> _roles = [
    {
      'image': 'assets/images/5.png',
      'title': 'Donor',
      'subtitle': 'Share excess food to help people in need',
    },
    {
      'image': 'assets/images/6.png',
      'title': 'Volunteer',
      'subtitle': 'Help deliver food to people in need',
    },
    {
      'image': 'assets/images/7.png',
      'title': 'Recipient',
      'subtitle': 'Receive donated food when in need',
    },
  ];

  Future<void> _onNext() async {
    if (_selectedIndex == null) {
      showCustomSnackBar(context,
          message: 'Please select a role first', isError: true);
      return;
    }

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .update({
        'role': _roles[_selectedIndex!]['title'],
      });

      // الانتقال لصفحة العنوان
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const AddressPickerScreen(),
        ),
      );

    } catch (e) {
      showCustomSnackBar(context,
          message: 'Something went wrong', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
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
                  Icons.chevron_left,
                  size: 30,
                  color: AppColors.teal,
                ),
              ),
            ),

            const SizedBox(height: 23),

            // العنوان
            Padding(
              padding: const EdgeInsets.only(left: 28),
              child: Text(
                'Choose your role to get started!',
                style: appText(
                  size: 38,
                  color: const Color(0xFF000000),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
            ),

            const SizedBox(height: 70),

            // المستطيلات
            ...List.generate(_roles.length, (index) {
              final isSelected = _selectedIndex == index;
              return Padding(
                padding: EdgeInsets.only(
                  left: 41,
                  bottom: index < 2 ? 16 : 0,
                ),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 329,
                    height: 111,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.orange.withOpacity(0.1)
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
                        // الصورة
                        SizedBox(
                          width: 120,
                          height: 111,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              bottomLeft: Radius.circular(10),
                            ),
                            child: Image.asset(
                              _roles[index]['image']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(width: 16),

                        // النصوص
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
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
              );
            }),

            const Spacer(),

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
    );
  }
}