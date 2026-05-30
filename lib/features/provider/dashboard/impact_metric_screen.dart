import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ImpactMetricScreen extends StatefulWidget {
  const ImpactMetricScreen({super.key});

  @override
  State<ImpactMetricScreen> createState() => _ImpactMetricScreenState();
}

class _ImpactMetricScreenState extends State<ImpactMetricScreen> {
  String _selectedPeriod = 'This month';

  final List<String> _periods = ['Today', 'This week', 'This month'];

  final List<FlSpot> _spots = [
    FlSpot(1, 220),
    FlSpot(5, 480),
    FlSpot(10, 240),
    FlSpot(15, 720),
    FlSpot(20, 320),
    FlSpot(25, 680),
    FlSpot(30, 380),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // زر الرجوع + العنوان
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.teal,
                      size: 24,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Impact metric',
                    style: appText(
                      size: 48,
                      color: const Color(0xFF1E1E1E),
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                  const Spacer(),
                  const SizedBox(width: 24),
                ],
              ),

              const SizedBox(height: 24),

              // Impact Summary
              Text(
                'Impact summary',
                style: appText(
                  size: 32,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.orange, width: 2),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.celebration,
                      color: AppColors.orange,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '20 meals donated from you this year !!',
                        style: appText(
                          size: 16.sp,
                          color: AppColors.black,
                          font: 'amiko',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Chart
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Chart Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Impact',
                          style: appText(
                            size: 18,
                            color: const Color(0xFF1E1E1E),
                            font: 'dongle',
                            weight: FontWeight.w700,
                          ).copyWith(height: 1),
                        ),
                        Expanded(
                          
                          child: SingleChildScrollView(
                            scrollDirection: Axis
                                .horizontal,
                            reverse:
                                true, 
                            child: Row(
                              children: _periods.map((period) {
                                final isSelected = _selectedPeriod == period;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedPeriod = period),
                                  child: Container(
                                    margin: EdgeInsets.only(
                                      left: 6.w,
                                    ), 
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 4.h, 
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.orange.withValues(
                                              alpha: 0.2,
                                            )
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(
                                        8.r,
                                      ), 
                                    ),
                                    child: Text(
                                      period,
                                      style: appText(
                                        size: 14.sp, 
                                        color: isSelected
                                            ? AppColors.orange
                                            : Colors.grey,
                                        font: 'alata',
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Line Chart
                    SizedBox(
                      height: 200,
                      child: LineChart(
                        LineChartData(
                          minY: 0,
                          maxY: 800,
                          gridData: FlGridData(
                            show: true,
                            horizontalInterval: 200,
                            getDrawingHorizontalLine: (value) => FlLine(
                              color: Colors.grey.withValues(alpha: 0.2),
                              strokeWidth: 1,
                            ),
                            drawVerticalLine: false,
                          ),
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 200,
                                reservedSize: 35,
                                getTitlesWidget: (value, meta) => Text(
                                  value.toInt().toString(),
                                  style: appText(
                                    size: 12,
                                    color: Colors.grey,
                                    font: 'alata',
                                  ),
                                ),
                              ),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 10,
                                getTitlesWidget: (value, meta) {
                                  if (value == 1 ||
                                      value == 10 ||
                                      value == 20 ||
                                      value == 30) {
                                    return Text(
                                      '${value.toInt()} Sep',
                                      style: appText(
                                        size: 11,
                                        color: Colors.grey,
                                        font: 'alata',
                                      ),
                                    );
                                  }
                                  return const SizedBox();
                                },
                              ),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          lineBarsData: [
                            LineChartBarData(
                              spots: _spots,
                              isCurved: true,
                              color: AppColors.orange,
                              barWidth: 2.5,
                              dotData: const FlDotData(show: false),
                              belowBarData: BarAreaData(
                                show: true,
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    AppColors.orange.withValues(alpha: 0.4),
                                    AppColors.orange.withValues(alpha: 0.0),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Bottom note
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: AppColors.orange,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "You're in the top 10% of donors this month!",
                          style: appText(
                            size: 13,
                            color: Colors.grey,
                            font: 'alata',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Impact Details
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.orange, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Impact details',
                      style: appText(
                        size: 40,
                        color: AppColors.orange,
                        font: 'dongle',
                        weight: FontWeight.w700,
                      ).copyWith(height: 1),
                    ),
                    const SizedBox(height: 12),
                    _buildDetailRow('Total donations made:', '25 donations'),
                    _buildDetailRow('People helped:', '300 meals served'),
                    _buildDetailRow('Weight donated:', '150 kg of food'),
                    _buildDetailRow('Funds contributed:', '14,560\$ raised'),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label ',
              style: appText(
                size: 24,
                color: AppColors.black,
                font: 'dongle',
                weight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: value,
              style: appText(size: 24, color: AppColors.black, font: 'dongle'),
            ),
          ],
        ),
      ),
    );
  }
}
