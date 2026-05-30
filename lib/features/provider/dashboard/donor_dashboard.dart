import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/features/provider/dashboard/donor_home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/auth/forms/gateway_screen.dart';
import 'package:softwar_project/features/provider/dashboard/donor_profile_screen.dart';
import 'package:softwar_project/features/provider/dashboard/donation_history_screen.dart';
import 'package:softwar_project/features/provider/dashboard/impact_metric_screen.dart';
import 'package:softwar_project/features/provider/dashboard/notifications_screen.dart';
import 'package:softwar_project/features/provider/dashboard/settings_screen.dart';
import 'package:softwar_project/features/provider/dashboard/donor_metric_screen.dart';
import 'package:softwar_project/features/provider/listings/donor_donate_page.dart';
import 'package:softwar_project/features/provider/listings/hunger_spot_screen.dart';

class DonorDashboard extends StatefulWidget {
  final String username;
  final String location;

  const DonorDashboard({
    super.key,
    required this.username,
    required this.location,
  });

  @override
  State<DonorDashboard> createState() => _DonorDashboardState();
}

class _DonorDashboardState extends State<DonorDashboard> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      DonorHome(
        username: widget.username,
        location: widget.location,
        onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
      ),
      const DonorDonatePage(),
      const HungerSpotScreen(),
      const DonorMetricScreen(),
    ];

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: _buildDrawer(context),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.background, 
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: AppColors.primary, 
        unselectedItemColor:
            AppColors.orange, 
        type: BottomNavigationBarType.fixed,
        elevation: 10, 
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'HOME',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.volunteer_activism_outlined),
            activeIcon: Icon(Icons.volunteer_activism),
            label: 'DONATE',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            activeIcon: Icon(Icons.location_on),
            label: 'SPOT',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'METRIC',
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primary,
                    radius: 30,
                    child: Text(
                      widget.username.isNotEmpty
                          ? widget.username[0].toUpperCase()
                          : 'D',
                      style: appText(
                        size: 28,
                        color: AppColors.white,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        widget.username,
                        style: appText(
                          size: 48,
                          color: const Color(0xFF1E1E1E),
                          font: 'dongle',
                          weight: FontWeight.w700,
                        ).copyWith(height: 1),
                      ),
                      Text(
                        'Donor',
                        style: appText(
                          size: 32,
                          color: AppColors.black,
                          font: 'dongle',
                        ).copyWith(height: .5),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.orange),
            _buildDrawerItem(Icons.person_outline, 'My profile', () {
              Navigator.pop(context); // أغلقي الـ Drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DonorProfileScreen()),
              );
            }),
            _buildDrawerItem(
              Icons.volunteer_activism_outlined,
              'Donation History',
              () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DonationHistoryScreen(),
                  ),
                );
              },
            ),
            _buildDrawerItem(
              Icons.track_changes_outlined,
              'Impact metrics',
              () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ImpactMetricScreen()),
                );
              },
            ),
            _buildDrawerItem(Icons.notifications_outlined, 'notifications', () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            }),
            _buildDrawerItem(Icons.settings_outlined, 'settings', () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            }),
            _buildDrawerItem(Icons.help_outline, 'help center', () {}),
            const Spacer(),
            const Divider(color: AppColors.orange),
            _buildDrawerItem(
              Icons.logout,
              'Logout',
              () => _showLogoutDialog(context),
              color: AppColors.black,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color color = const Color(0xFF1E1E1E),
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.orange.withValues(alpha: 0.54),
        size: 35,
      ),
      title: Text(
        title,
        style: appText(
          size: 40,
          color: color,
          font: 'dongle',
          weight: FontWeight.w400,
        ).copyWith(height: 1),
      ),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            const Text('👋', style: TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            Text(
              'Leaving Already?',
              style: appText(
                size: 24,
                color: AppColors.primary,
                font: 'dongle',
                weight: FontWeight.w700,
              ).copyWith(height: 1),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Are you sure you want to log out?',
              style: appText(
                size: 18,
                color: const Color(0xFF1E1E1E),
                font: 'dongle',
                weight: FontWeight.w700,
              ).copyWith(height: 1),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              "You'll need to log in again to continue donating food.",
              style: appText(size: 16, color: Colors.grey, font: 'amiko'),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    if (!context.mounted) return;
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const GatewayScreen()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Logout',
                    style: appText(
                      size: 20,
                      color: AppColors.white,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: appText(
                      size: 20,
                      color: AppColors.primary,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
