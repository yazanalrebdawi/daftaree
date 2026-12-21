import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

class ExchangeRateHistoryHeader extends StatelessWidget {
  const ExchangeRateHistoryHeader({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(child: _TitleBlock()),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onBack,
          child: Icon(
            Icons.arrow_back,
            color: AppColors.ink,
            size: UI.sizes.iconMd,
          ),
        ),
      ],
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _TitleRow(),
        const SizedBox(height: 4),
        Text(
          AppStrings.exchangeRateHistorySubtitle,
          style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          AppStrings.exchangeRateHistory,
          style: UI.typography.headlineSmall,
        ),
        const _ReadOnlyBadge(),
      ],
    );
  }
}

class _ReadOnlyBadge extends StatelessWidget {
  const _ReadOnlyBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        AppStrings.exchangeRateHistoryReadOnly,
        style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
      ),
    );
  }
}
