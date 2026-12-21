import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/domain/entities/exchange_rate_record.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';

class ExchangeRateHistoryList extends StatelessWidget {
  const ExchangeRateHistoryList({
    required this.history,
    required this.now,
    super.key,
  });

  final List<ExchangeRateRecord> history;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 48),
        child: Text(
          AppStrings.exchangeRateHistoryEmpty,
          textAlign: TextAlign.center,
          style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Column(
        children: [
          for (var i = 0; i < history.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.line),
            ExchangeRateHistoryTile(
              record: history[i],
              isCurrent: i == 0,
              now: now,
            ),
          ],
        ],
      ),
    );
  }
}

class ExchangeRateHistoryTile extends StatelessWidget {
  const ExchangeRateHistoryTile({
    required this.record,
    required this.isCurrent,
    required this.now,
    super.key,
  });

  final ExchangeRateRecord record;
  final bool isCurrent;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          const _ClockMark(),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              children: [
                Text(
                  formatExchangeRate(record.sypPerUsd),
                  textDirection: TextDirection.ltr,
                  style: UI.typography.amount(const TextStyle(fontSize: 14)),
                ),
                if (isCurrent) ...[
                  const SizedBox(width: 8),
                  const _CurrentBadge(),
                ],
              ],
            ),
          ),
          _WhenLabel(at: record.recordedAt, now: now),
        ],
      ),
    );
  }
}

class _ClockMark extends StatelessWidget {
  const _ClockMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.paper,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.schedule,
        size: UI.sizes.iconSm,
        color: AppColors.muted,
      ),
    );
  }
}

class _CurrentBadge extends StatelessWidget {
  const _CurrentBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        AppStrings.exchangeRateCurrent,
        style: UI.typography.labelSmall.copyWith(color: AppColors.surface),
      ),
    );
  }
}

class _WhenLabel extends StatelessWidget {
  const _WhenLabel({required this.at, required this.now});

  final DateTime at;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          formatExchangeRateClock(at),
          style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
        ),
        Text(
          formatExchangeRateHistoryDate(at, now),
          style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
