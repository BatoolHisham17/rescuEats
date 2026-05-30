import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/core/widgets/custom_snackbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _doNotDisturb = true;
  bool _appLock = true;
  String _selectedLanguage = 'English';

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor:AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Select Language',
          style: appText(
            size: 40,
            color: AppColors.primary,
            font: 'dongle',
            weight: FontWeight.w700,
          ).copyWith(height: 1),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['English', 'Arabic'].map((lang) {
            return GestureDetector(
              onTap: () {
                Navigator.pop(context);
                if (lang == 'Arabic') {
                  showCustomSnackBar(
                    context,
                    message: 'Arabic support coming soon! 🚀',
                  );
                } else {
                  setState(() => _selectedLanguage = lang);
                }
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedLanguage == lang
                      ? AppColors.orange.withValues(alpha: 0.3)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _selectedLanguage == lang
                        ? AppColors.orange
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  lang,
                  style: appText(
                    size: 30,
                    color: AppColors.primary,
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // العنوان
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.teal,
                      size: 24,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Settings',
                  style: appText(
                    size: 48,
                    color: const Color(0xFF1E1E1E),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
                const Spacer(),
                const SizedBox(width: 40),
              ],
            ),

            const SizedBox(height: 50),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Language
                  _buildSettingsTile(
                    icon: Icons.language,
                    title: 'language',
                    trailing: GestureDetector(
                      onTap: _showLanguageDialog,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _selectedLanguage,
                            style: appText(
                              size: 14,
                              color: AppColors.primary,
                              font: 'alata',
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height:20),

                  // Notifications
                  _buildSettingsTile(
                    icon: Icons.notifications,
                    title: 'notifications',
                    trailing: Switch(
                      value: _notifications,
                      onChanged: (val) =>
                          setState(() => _notifications = val),
                      activeColor: AppColors.orange,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Do Not Disturb
                  _buildSettingsTile(
                    icon: Icons.do_not_disturb_on_outlined,
                    title: 'do not disturb',
                    trailing: Switch(
                      value: _doNotDisturb,
                      onChanged: (val) =>
                          setState(() => _doNotDisturb = val),
                      activeColor: AppColors.orange,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // App Lock
                  _buildSettingsTile(
                    icon: Icons.lock_outline,
                    title: 'app lock',
                    trailing: Switch(
                      value: _appLock,
                      onChanged: (val) => setState(() => _appLock = val),
                      activeColor: AppColors.orange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
Widget _buildSettingsTile({
  required IconData icon,
  required String title,
  required Widget trailing,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.primary, width: 2),
    ),
    child: Row(
      children: [
        Icon(
          icon,
          color: AppColors.orange.withValues(alpha: 0.5),
          size: 30,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: appText(
              size: 36,
              color: const Color(0xFF1E1E1E),
              font: 'dongle',
              weight: FontWeight.w700,
            ).copyWith(height: 1),
          ),
        ),
        trailing,
      ],
    ),
  );
}
}