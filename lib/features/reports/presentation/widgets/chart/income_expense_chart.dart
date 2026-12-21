import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/reports/data/models/report_chart_point_model.dart';

const double _barWidth = 10;
const double _chartHeight = 180;

class IncomeExpenseChart extends StatelessWidget {
  const IncomeExpenseChart({required this.buckets, super.key});

  final List<ReportChartPointModel> buckets;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (buckets.isEmpty)
            const _EmptyChart()
          else ...[
            Text(
              AppStrings.incomeAndExpenses,
              style: UI.typography.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _LegendItem(
                  color: AppColors.primary,
                  label: AppStrings.incomeLabel,
                ),
                const SizedBox(width: 16),
                _LegendItem(
                  color: AppColors.accent,
                  label: AppStrings.expenseLabel,
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: _chartHeight,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= buckets.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              buckets[index].label,
                              style: UI.typography.labelSmall.copyWith(
                                color: AppColors.muted,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < buckets.length; i++)
                      BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: usdCentsFromDecimal(buckets[i].incomeUsd) /
                                100,
                            color: AppColors.primary,
                            width: _barWidth,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          BarChartRodData(
                            toY: usdCentsFromDecimal(buckets[i].expenseUsd) /
                                100,
                            color: AppColors.accent,
                            width: _barWidth,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EmptyChart extends StatelessWidget {
  const _EmptyChart();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          const Icon(
            Icons.bar_chart_outlined,
            color: AppColors.muted,
            size: UISize.iconLg,
          ),
          const SizedBox(height: 12),
          Text(
            AppStrings.reportPeriodEmptyTitle,
            textAlign: TextAlign.center,
            style: UI.typography.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(
            AppStrings.reportPeriodEmptyBody,
            textAlign: TextAlign.center,
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: UI.typography.labelSmall.copyWith(
            color: AppColors.muted,
          ),
        ),
      ],
    );
  }
}
