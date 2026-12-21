/// Report window. API values are `weekly` and `monthly`.
enum ReportPeriod { weekly, monthly }

String reportPeriodCode(ReportPeriod period) => switch (period) {
      ReportPeriod.weekly => 'weekly',
      ReportPeriod.monthly => 'monthly',
    };
