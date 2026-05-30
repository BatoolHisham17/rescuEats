import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';
import 'package:softwar_project/features/auth/forms/completion_screen.dart';
import 'package:softwar_project/core/constants/temp_user_data.dart';
import 'package:geolocator/geolocator.dart';

class AddressPickerScreen extends StatefulWidget {
  const AddressPickerScreen({super.key});

  @override
  State<AddressPickerScreen> createState() => _AddressPickerScreenState();
}

class _AddressPickerScreenState extends State<AddressPickerScreen> {
  final _locationController = TextEditingController();
  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      showCustomSnackBar(
        context,
        message: 'Please enable GPS on your device',
        isError: true,
      );
      await Geolocator.openLocationSettings();
      return;
    }
    try {
      // تحقق من الصلاحيات
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          showCustomSnackBar(
            context,
            message: 'Location permission denied',
            isError: true,
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        showCustomSnackBar(
          context,
          message: 'Enable location from settings',
          isError: true,
        );
        return;
      }

      // احصلي على الموقع
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      // احفظي الموقع في الخانة
      if (!mounted) return;
      setState(() {
        _locationController.text =
            '${position.latitude}, ${position.longitude}';
      });
      if (!mounted) return;
      showCustomSnackBar(context, message: 'Location detected!');
    } catch (e) {
      if (!mounted) return;
      showCustomSnackBar(
        context,
        message: 'Could not get location',
        isError: true,
      );
    }
  }

  Future<void> _onFinish() async {
    // التحقق من خانة الموقع
    if (_locationController.text.trim().isEmpty) {
      showCustomSnackBar(
        context,
        message: 'Please enter or detect your location',
        isError: true,
      );
      return;
    }

    final location = _locationController.text.trim();
    TempUserData.location = location;

    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: TempUserData.email,
            password: TempUserData.password,
          );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
            'username': TempUserData.username,
            'email': TempUserData.email,
            'phone': TempUserData.phone,
            'role': TempUserData.role,
            'location': TempUserData.location,
            'createdAt': DateTime.now(),
          });

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CompletionScreen()),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      if (e.code == 'email-already-in-use') {
        showCustomSnackBar(
          context,
          message: 'This email is already registered',
          isError: true,
        );
      } else {
        showCustomSnackBar(
          context,
          message: 'Something went wrong',
          isError: true,
        );
      }
    }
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

              const SizedBox(height: 16),

              // Almost Done...
              Padding(
                padding: const EdgeInsets.only(left: 29),
                child: Text(
                  'Almost Done...',
                  style: appText(
                    size: 48,
                    color: AppColors.black,
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
              ),

              // Add your address!
              Padding(
                padding: const EdgeInsets.only(left: 29),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Add your ',
                        style: appText(
                          size: 48,
                          color: AppColors.black,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                      TextSpan(
                        text: 'address',
                        style: appText(
                          size: 48,
                          color: AppColors.teal,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                      TextSpan(
                        text: '!',
                        style: appText(
                          size: 48,
                          color: AppColors.black,
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // الصورة
              Center(
                child: Image.asset(
                  'assets/images/5.png',
                  width: 369,
                  height: 295,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 24),

              // خانة وحدة
              Center(
                child: _buildTextField(
                  hint: 'Enter your location',
                  controller: _locationController,
                  suffixIcon: IconButton(
                    icon: Icon(Icons.my_location, color: AppColors.orange),
                    onPressed: _getCurrentLocation,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // زر GPS كبير
              Center(
                child: GestureDetector(
                  onTap: _getCurrentLocation,
                  child: Container(
                    width: 329,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.teal, width: 2),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.my_location, color: AppColors.teal),
                        const SizedBox(width: 8),
                        Text(
                          'Use Current Location',
                          style: appText(
                            size: 20,
                            color: AppColors.teal,
                            font: 'alata',
                            weight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // زر Finish
              Center(
                child: Container(
                  width: 316,
                  height: 69,
                  margin: const EdgeInsets.only(bottom: 40),
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  child: ElevatedButton(
                    onPressed: _onFinish,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    child: Text(
                      'Finish',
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

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    Widget? suffixIcon,
  }) {
    return SizedBox(
      width: 329,
      height: 56,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: appText(
            size: 20,
            
            color: AppColors.black,
            font: 'alata',
            weight: FontWeight.w400,
          ),
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.orange, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.orange, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
      ),
    );
  }
}
