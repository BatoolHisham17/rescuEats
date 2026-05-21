import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';
import 'package:softwar_project/features/auth/role_selection_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _showPassword = false;
  bool _emailTouched = false;
  bool _passwordTouched = false;

  String? _emailError;
  String? _passwordError;

  String? _validateEmail(String email) {
    if (email.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return 'Invalid email format';
    }
    return null;
  }

  String? _validatePassword(String password) {
    if (password.isEmpty) return 'Password is required';
    return null;
  }

  Future<void> _onLogin() async {
    setState(() {
      _emailTouched = true;
      _passwordTouched = true;
      _emailError = _validateEmail(_emailController.text);
      _passwordError = _validatePassword(_passwordController.text);
    });

    if (_emailError != null || _passwordError != null) return;

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      showCustomSnackBar(context, message: 'Welcome back!');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        showCustomSnackBar(
          context,
          message: 'No account found with this email',
          isError: true,
        );
      } else if (e.code == 'wrong-password') {
        showCustomSnackBar(
          context,
          message: 'Incorrect password',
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

  Future<void> _onForgotPassword() async {
    if (_emailController.text.trim().isEmpty) {
      showCustomSnackBar(
        context,
        message: 'Enter your email first',
        isError: true,
      );
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _emailController.text.trim(),
      );
      showCustomSnackBar(
        context,
        message: 'Reset email sent! Check your inbox',
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        showCustomSnackBar(
          context,
          message: 'No account found with this email',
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
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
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
              // Hello Back!
              SizedBox(
                width: 329,
                child: Text(
                  'Hello Back!',
                  style: appText(
                    size: 64,
                    color: const Color(0xFF1E1E1E),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
              ),

              const SizedBox(height: 24),

              // Email
              _buildTextField(
                hint: 'Enter your email',
                isPassword: false,
                controller: _emailController,
                errorText: _emailTouched ? _emailError : null,
                onChanged: (val) {
                  setState(() {
                    _emailTouched = true;
                    _emailError = _validateEmail(val);
                  });
                },
              ),
              const SizedBox(height: 16),

              _buildTextField(
                hint: 'Enter your password',
                isPassword: true,
                controller: _passwordController,
                showToggle: true,
                isVisible: _showPassword,
                onToggle: () => setState(() => _showPassword = !_showPassword),
                errorText: _passwordTouched ? _passwordError : null,
                onChanged: (val) {
                  setState(() {
                    _passwordTouched = true;
                    _passwordError = _validatePassword(val);
                  });
                },
              ),

              const SizedBox(height: 8),

              // Forgot Password
              SizedBox(
                width: 329,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: _onForgotPassword,
                    child: Text(
                      'Forgot password?',
                      style: appText(
                        size: 24,
                        color: const Color(0xCC000000),
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // زر Login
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
                  onPressed: _onLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: Text(
                    'Login',
                    style: appText(
                      size: 36,
                      color: AppColors.white,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                ),
              ),

              const SizedBox(height: 400),

              // Don't have an account?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?  ",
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
                        MaterialPageRoute(
                          builder: (_) => const RoleSelectionScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Sign up',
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
    required bool isPassword,
    required TextEditingController controller,
    bool showToggle = false,
    bool isVisible = false,
    VoidCallback? onToggle,
    String? errorText,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 329,
          height: 56,
          child: TextField(
            controller: controller,
            obscureText: isPassword && !isVisible,
            onChanged: onChanged,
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
          SizedBox(
            width: 329,
            child: Padding(
              padding: const EdgeInsets.only(top: 4, left: 8),
              child: Text(
                errorText,
                style: appText(size: 14, color: Colors.red, font: 'alata'),
              ),
            ),
          ),
      ],
    );
  }
}
