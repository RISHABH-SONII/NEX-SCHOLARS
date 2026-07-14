import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../models/dashboard_metrics_model.dart';

class TrendChartsPanel extends StatelessWidget {
  const TrendChartsPanel({super.key, required this.metrics});

  final DashboardMetricsModel metrics;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Institution Growth'),
                  const SizedBox(height: AppSizes.md),
                  SizedBox(
                    height: 280,
                    child: _LineChart(points: metrics.institutionGrowth),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSizes.lg),
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Subscription Mix'),
                  const SizedBox(height: AppSizes.md),
                  SizedBox(
                    height: 280,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 44,
                        sections: [
                          for (final metric in metrics.subscriptionMetrics)
                            PieChartSectionData(
                              title: metric.plan,
                              value: metric.revenueShare,
                              radius: 78,
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LineChart extends StatelessWidget {
  const _LineChart({required this.points});

  final List<ChartPointModel> points;

  @override
  Widget build(BuildContext context) {
    final spots = [
      for (var i = 0; i < points.length; i++)
        FlSpot(i.toDouble(), points[i].value),
    ];

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true),
        titlesData: const FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 3,
            dotData: const FlDotData(show: false),
          ),
        ],
      ),
    );
  }
}
