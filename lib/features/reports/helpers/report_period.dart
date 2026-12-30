/// Report window. API values are `week` and `month`.
enum ReportPeriod { weekly, monthly }

String reportPeriodCode(ReportPeriod period) => switch (period) {
      ReportPeriod.weekly => 'week',
      ReportPeriod.monthly => 'month',
    };
