import 'package:flutter/material.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, dynamic>> _todayNotifications = const [
    {
      'title': 'Donation Picked Up!',
      'body':
          'A volunteer has successfully picked up your donation. Thank you for your kindness!',
    },
    {
      'title': 'Upcoming Donation Reminder',
      'body':
          'You have a scheduled donation for tomorrow at 10 AM. Get ready to make an impact!',
    },
    {'title': 'Milestone Achieved!', 'body': ''},
  ];

  final List<Map<String, dynamic>> _yesterdayNotifications = const [
    {
      'title': "You've Earned a New Badge!",
      'body':
          'You unlocked the Bronze donor badge for your amazing contributions!',
    },
    {'title': 'Thank You, Message Received', 'body': ''},
    {
      'title': 'Urgent Donation Request',
      'body':
          'A nearby hunger spot needs immediate food assistance. Can you help?',
    },
  ];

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
                  'notifications',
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

            const SizedBox(height: 40),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Today
                  Stack(
                    children: [
                      // الحدود
                      Text(
                        'today',
                        style:
                            appText(
                              size: 40,
                              color: Colors.transparent,
                              font: 'dongle',
                              weight: FontWeight.w700,
                            ).copyWith(
                              foreground: Paint()
                                ..style = PaintingStyle.stroke
                                ..strokeWidth = 1.5
                                ..color = AppColors.orange,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ..._todayNotifications.map((n) => _buildNotificationCard(n)),

                  const SizedBox(height: 16),

                  // Yesterday
                  Stack(
                    children: [
                      // الحدود
                      Text(
                        'yesterday',
                        style:
                            appText(
                              size: 40,
                              color: Colors.transparent,
                              font: 'dongle',
                              weight: FontWeight.w700,
                            ).copyWith(
                              foreground: Paint()
                                ..style = PaintingStyle.stroke
                                ..strokeWidth = 1.5
                                ..color = AppColors.orange,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ..._yesterdayNotifications.map(
                    (n) => _buildNotificationCard(n),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.orange, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notification['title'],
            style: appText(
              size: 18,
              color: const Color(0xFF1E1E1E),
              font: 'amiko',
              weight: FontWeight.w700,
            ).copyWith(height: 1),
          ),
          if (notification['body'].isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              notification['body'],
              style: appText(size: 15, color: Colors.grey, font: 'amiko').copyWith(height: 1.2),
            ),
          ],
        ],
      ),
    );
  }
}
