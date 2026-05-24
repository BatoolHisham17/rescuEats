import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/auth/forms/login_screen.dart';
import 'package:softwar_project/services/auth_service.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';
import 'package:softwar_project/features/auth/forms/role_selection_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _submitted = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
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
    final passwordError = _validatePassword(_passwordController.text);
    final confirmError = _validateConfirm(_confirmPasswordController.text);

    if (_usernameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty ||
        emailError != null ||
        passwordError != null ||
        confirmError != null) {
      return;
    }

    // Firebase
    final error = await AuthService().signUp(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      username: _usernameController.text.trim(),
    );
    if (error != null) {
      showCustomSnackBar(context, message: error, isError: true);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ChooseRoleScreen()),
      );
    }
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
              const SizedBox(height: 41),

              SizedBox(
                width: 329,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello...',
                      style: appText(
                        size: 64,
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
                              size: 38,
                              color: AppColors.orange,
                              font: 'dongle',
                              weight: FontWeight.w700,
                            ).copyWith(height: 1),
                          ),
                          TextSpan(
                            text: 'to get started!',
                            style: appText(
                              size: 38,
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

              const SizedBox(height: 24),

              _buildTextField(
                hint: 'Enter your username',
                controller: _usernameController,
                errorText: _submitted && _usernameController.text.isEmpty
                    ? 'Username is required'
                    : null,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                hint: 'Enter your email',
                controller: _emailController,
                errorText: _emailController.text.isEmpty
                    ? null
                    : _validateEmail(_emailController.text),
              ),
              const SizedBox(height: 16),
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
              const SizedBox(height: 16),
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

              const SizedBox(height: 24),

              Container(
                width: 261,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: AppColors.primary, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x40000000),
                      blurRadius: 4,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _onSignUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: Text(
                    'Sign up',
                    style: appText(
                      size: 36,
                      color: AppColors.white,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                ),
              ),

              const SizedBox(height: 255),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?  ',
                    style: appText(
                      size: 24,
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
                        size: 24,
                        color: AppColors.orange,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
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
          width: 329,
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
                size: 20,
                color: const Color(0x6E000000),
                font: 'alata',
                weight: FontWeight.w400,
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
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
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: errorText != null ? Colors.red : AppColors.orange,
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: errorText != null ? Colors.red : AppColors.orange,
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.primary, width: 2),
              ),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 8),
            child: Text(
              errorText,
              style: appText(size: 14, color: Colors.red, font: 'alata'),
            ),
          ),
      ],
    );
  }
}
