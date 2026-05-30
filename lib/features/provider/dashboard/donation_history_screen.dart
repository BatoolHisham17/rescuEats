import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';

class DonationHistoryScreen extends StatefulWidget {
  const DonationHistoryScreen({super.key});

  @override
  State<DonationHistoryScreen> createState() => _DonationHistoryScreenState();
}

class _DonationHistoryScreenState extends State<DonationHistoryScreen> {
  List<Map<String, dynamic>> _donations = [];
  bool _isLoading = true;

  // Mock Data
  final List<Map<String, dynamic>> _mockDonations = [
    {
      'foodName': '20 packs of sliced white bread',
      'recipientName': 'hope charity',
      'date': '31 May',
    },
    {
      'foodName': '15 boxes of assorted pastries',
      'recipientName': 'Salam charity',
      'date': '4 June',
    },
    {
      'foodName': '20 packs of sliced white bread',
      'recipientName': 'hope charity',
      'date': '31 May',
    },
    {
      'foodName': '15 boxes of assorted pastries',
      'recipientName': 'Salam charity',
      'date': '4 June',
    },
    {
      'foodName': '15 boxes of assorted pastries',
      'recipientName': 'Salam charity',
      'date': '4 June',
    },
    {
      'foodName': '8 trays of croissants',
      'recipientName': 'hope charity',
      'date': '7 June',
    },
    {
      'foodName': '10 loaves of sourdough bread',
      'recipientName': 'Salam charity',
      'date': '12 June',
    },
    {
      'foodName': '20 packs of pita bread',
      'recipientName': 'hope charity',
      'date': '18 June',
    },
    {
      'foodName': '6 boxes of muffins',
      'recipientName': 'Salam charity',
      'date': '22 June',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadDonations();
  }

  Future<void> _loadDonations() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final snapshot = await FirebaseFirestore.instance
          .collection('donations')
          .where('donorId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .get();

      final donations = snapshot.docs.map((doc) => doc.data()).toList();

      setState(() {
        _donations = donations.isEmpty ? _mockDonations : donations;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _donations = _mockDonations;
        _isLoading = false;
      });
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
            const SizedBox(height: 20),

            // زر الرجوع + العنوان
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
                  'Donation History',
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

            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                'My Donations',
                style: appText(
                  size: 32,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
            ),

            const SizedBox(height: 26),

            _isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  )
                : Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _donations.length,
                      itemBuilder: (context, index) {
                        final donation = _donations[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 15),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppColors.orange,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      donation['foodName'] ?? '',
                                      style: appText(
                                        size: 18,
                                        color: const Color(0xFF1E1E1E),
                                        font: 'amiko',
                                        weight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'Delivered to ${donation['recipientName'] ?? ''}',
                                      style: appText(
                                        size: 16,
                                        color: Colors.grey,
                                        font: 'amiko',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                donation['date'] ?? '',
                                style: appText(
                                  size: 16,
                                  color: Colors.grey,
                                  font: 'amiko',
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
