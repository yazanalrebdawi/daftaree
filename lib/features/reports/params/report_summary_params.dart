class ReportSummaryParams {
  const ReportSummaryParams({
    this.period,
    this.date,
  });

  final String? period;
  final String? date;

  Map<String, dynamic> toQuery() => {
        if (period != null && period!.isNotEmpty) 'period': period,
        if (date != null && date!.isNotEmpty) 'date': date,
      };
}
