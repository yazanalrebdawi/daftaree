import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';

/// Relative label for the day of a customer's last movement, such as "اليوم" or "منذ 5 أيام".
String lastMovementLabel(DateTime movedAt, DateTime now) {
  final days =
      DateUtils.dateOnly(now).difference(DateUtils.dateOnly(movedAt)).inDays;

  return switch (days) {
    0 => AppStrings.lastMovementToday,
    1 => AppStrings.lastMovementYesterday,
    2 => AppStrings.lastMovementTwoDaysAgo,
    _ => '${AppStrings.lastMovementDaysAgo} $days ${AppStrings.daysUnit}',
  };
}
