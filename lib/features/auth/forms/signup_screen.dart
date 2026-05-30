import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/auth/forms/login_screen.dart';
import 'package:softwar_project/features/auth/forms/role_selection_screen.dart';
import 'package:softwar_project/core/constants/temp_user_data.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _submitted = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String email) {
    if (email.isEmpty) return null;
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return 'Invalid email format';
    }
    return null;
  }

  String? _validatePhone(String phone) {
    if (phone.isEmpty) return 'Phone number is required';
    if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(phone)) {
      return 'Invalid phone number';
    }
    return null;
  }

  String? _validatePassword(String password) {
    if (password.isEmpty) return null;
    if (password.length < 8) return 'At least 8 characters';
    if (!password.contains(RegExp(r'[A-Z]'))) return 'Add uppercase letter';
    if (!password.contains(RegExp(r'[a-z]'))) return 'Add lowercase letter';
    if (!password.contains(RegExp(r'[0-9]'))) return 'Add a number';
    if (!password.contains(RegExp(r'[!@#\$%^&*]'))) return 'Add a symbol';
    return null;
  }

  String? _validateConfirm(String confirm) {
    if (confirm.isEmpty) return null;
    if (confirm != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  void _onSignUp() async {
    setState(() => _submitted = true);

    final emailError = _validateEmail(_emailController.text);
    final phoneError = _validatePhone(_phoneController.text);
    final passwordError = _validatePassword(_passwordController.text);
    final confirmError = _validateConfirm(_confirmPasswordController.text);

    if (_usernameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty ||
        emailError != null ||
        phoneError != null ||
        passwordError != null ||
        confirmError != null) {
      return;
    }

    // احفظي مؤقتاً بس لا ترسلي لـ Firebase
    TempUserData.username = _usernameController.text.trim();
    TempUserData.email = _emailController.text.trim();
    TempUserData.phone = _phoneController.text.trim();
    TempUserData.password = _passwordController.text;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChooseRoleScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 41),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               SizedBox(height: 41.h),

              SizedBox(
                width: 329.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello...',
                      style: appText(
                        size: 64.sp,
                        color: const Color(0xFF1E1E1E),
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'sign up ',
                            style: appText(
                              size: 38.sp,
                              color: AppColors.orange,
                              font: 'dongle',
                              weight: FontWeight.w700,
                            ).copyWith(height: 1),
                          ),
                          TextSpan(
                            text: 'to get started!',
                            style: appText(
                              size: 38.sp,
                              color: const Color(0xFF1E1E1E),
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

               SizedBox(height: 24.h),

              _buildTextField(
                hint: 'Enter your username',
                controller: _usernameController,
                errorText: _submitted && _usernameController.text.isEmpty
                    ? 'Username is required'
                    : null,
              ),
               SizedBox(height: 16.h),
              _buildTextField(
                hint: 'Enter your email',
                controller: _emailController,
                errorText: _emailController.text.isEmpty
                    ? null
                    : _validateEmail(_emailController.text),
              ),
               SizedBox(height: 16.h),
              _buildTextField(
                hint: 'Enter your phone number',
                controller: _phoneController,
                errorText: _phoneController.text.isEmpty
                    ? null
                    : _validatePhone(_phoneController.text),
              ),
               SizedBox(height: 16.h),
              _buildTextField(
                hint: 'Enter your password',
                controller: _passwordController,
                isPassword: true,
                showToggle: true,
                isVisible: _showPassword,
                onToggle: () => setState(() => _showPassword = !_showPassword),
                errorText: _passwordController.text.isEmpty
                    ? null
                    : _validatePassword(_passwordController.text),
              ),
               SizedBox(height: 16.h),
              _buildTextField(
                hint: 'Confirm your password',
                controller: _confirmPasswordController,
                isPassword: true,
                showToggle: true,
                isVisible: _showConfirmPassword,
                onToggle: () => setState(
                  () => _showConfirmPassword = !_showConfirmPassword,
                ),
                errorText: _confirmPasswordController.text.isEmpty
                    ? null
                    : _validateConfirm(_confirmPasswordController.text),
              ),

              SizedBox(height: 24.h),

              Container(
                width: 261.w,
                height: 42.h,
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50.r),
                  border: Border.all(color: AppColors.primary, width: 2.w),
                  boxShadow:  [
                    BoxShadow(
                      color: Color(0x40000000),
                      blurRadius: 4.h,
                      offset: Offset(0, 4.h),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _onSignUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                  child: Text(
                    'Sign up',
                    style: appText(
                      size: 36.sp,
                      color: AppColors.white,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                ),
              ),

               SizedBox(height: 190.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?  ',
                    style: appText(
                      size: 24.sp,
                      color: const Color(0xFF000000),
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    },
                    child: Text(
                      'Login',
                      style: appText(
                        size: 24.sp,
                        color: AppColors.orange,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                  ),
                ],
              ),

               SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
    bool showToggle = false,
    bool isVisible = false,
    VoidCallback? onToggle,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 329.w,
          height: 56,
          child: TextField(
            controller: controller,
            obscureText: isPassword && !isVisible,
            onChanged: (_) {
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: appText(
                size: 20.sp,
                color: const Color(0x6E000000),
                font: 'alata',
                weight: FontWeight.w400,
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding:  EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              suffixIcon: showToggle
                  ? IconButton(
                      icon: Icon(
                        isVisible ? Icons.visibility : Icons.visibility_off,
                        color: AppColors.orange,
                      ),
                      onPressed: onToggle,
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: errorText != null ? Colors.red : AppColors.orange,
                  width: 2.w,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: errorText != null ? Colors.red : AppColors.orange,
                  width: 2.w,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: AppColors.primary, width: 2.w),
              ),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding:  EdgeInsets.only(top: 4.h, left: 8.w),
            child: Text(
              errorText,
              style: appText(size: 14.sp, color: Colors.red, font: 'alata'),
            ),
          ),
      ],
    );
  }
}
