import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/features/reports/domain/entities/report_bucket.dart';

class ReportPeriodToggle extends StatelessWidget {
  const ReportPeriodToggle({
    required this.period,
    required this.onChanged,
    super.key,
  });

  final ReportPeriod period;
  final ValueChanged<ReportPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<ReportPeriod>(
        showSelectedIcon: false,
        selected: {period},
        onSelectionChanged: (selection) => onChanged(selection.first),
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColors.line,
          selectedBackgroundColor: AppColors.surface,
          foregroundColor: AppColors.muted,
          selectedForegroundColor: AppColors.ink,
          side: BorderSide.none,
        ),
        // Monthly comes first so it sits at the start side, as in the design.
        segments: const [
          ButtonSegment(
            value: ReportPeriod.monthly,
            label: Text(AppStrings.periodMonthly),
          ),
          ButtonSegment(
            value: ReportPeriod.weekly,
            label: Text(AppStrings.periodWeekly),
          ),
        ],
      ),
    );
  }
}
