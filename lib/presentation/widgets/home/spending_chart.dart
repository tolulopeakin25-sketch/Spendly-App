import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../config/colors.dart';

class SpendingChart extends StatelessWidget {
  const SpendingChart({super.key});

  @override
  Widget build(BuildContext context) {
    final dataPoints = [
      const FlSpot(0, 1200),
      const FlSpot(1, 1500),
      const FlSpot(2, 1350),
      const FlSpot(3, 1800),
      const FlSpot(4, 1700),
      const FlSpot(5, 2100),
      const FlSpot(6, 2450),
    ];

    return SizedBox(
      height: 60,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: 6,
          minY: 800,
          maxY: 2600,
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: dataPoints,
              isCurved: true,
              curveSmoothness: 0.35,
              color: AppColors.primary,
              barWidth: 2.5,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primary.withOpacity(0.3),
                    AppColors.primary.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ],
          lineTouchData: const LineTouchData(enabled: false),
        ),
      ),
    );
  }
}
