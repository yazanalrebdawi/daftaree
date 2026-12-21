enum ReportPeriod { weekly, monthly }

/// Income and expenses for one chart column, such as a week or a day. Amounts are in US cents.
class ReportBucket {
  const ReportBucket({
    required this.label,
    required this.incomeCents,
    required this.expenseCents,
  });

  final String label;
  final int incomeCents;
  final int expenseCents;
}

/// One expense category and how much it cost in the period. Amounts are in US cents.
class ExpenseCategoryTotal {
  const ExpenseCategoryTotal({required this.label, required this.cents});

  final String label;
  final int cents;
}

extension ReportBucketTotals on List<ReportBucket> {
  int get incomeCents => fold(0, (sum, bucket) => sum + bucket.incomeCents);

  int get expenseCents => fold(0, (sum, bucket) => sum + bucket.expenseCents);
}
