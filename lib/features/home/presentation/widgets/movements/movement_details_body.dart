import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/presentation/pages/movement_details_page.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/voice_note_button.dart';

class MovementDetailsBody extends StatelessWidget {
  const MovementDetailsBody({
    required this.movement,
    required this.onBack,
    required this.onEdit,
    required this.onDelete,
    required this.onIssueInvoice,
    this.onOpenInvoice,
    this.voicePath,
    this.showActions = true,
    super.key,
  });

  final TransactionModel movement;
  final String? voicePath;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onIssueInvoice;
  final VoidCallback? onOpenInvoice;
  final bool showActions;

  @override
  Widget build(BuildContext context) {
    final amount = movementAmountView(movement);
    final isMoneyIn = transactionIsMoneyIn(movement);
    final amountColor = isMoneyIn ? AppColors.primary : AppColors.accent;
    final sentence = transactionOriginalSentence(movement);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.pageGutter,
            8,
            AppSizes.pageGutter,
            0,
          ),
          child: MovementDetailsHeader(onBack: onBack),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.pageGutter),
            children: [
              _AmountCard(amount: amount, color: amountColor),
              if (transactionRateSyp(movement) != null) ...[
                const SizedBox(height: 12),
                _RateCard(rate: transactionRateSyp(movement)!),
              ],
              const SizedBox(height: 12),
              _FactsCard(movement: movement),
              if (sentence.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  AppStrings.movementOriginalSentence,
                  style: UI.typography.labelMedium.copyWith(
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 8),
                _SentenceCard(sentence: sentence),
              ],
              if (voicePath != null) ...[
                const SizedBox(height: 12),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: VoiceNoteButton(path: voicePath!),
                ),
              ],
            ],
          ),
        ),
        if (showActions)
          Padding(
            padding: const EdgeInsets.all(AppSizes.pageGutter),
            child: _DetailsActions(
              showIssueInvoice: movement.type == 'income',
              onIssueInvoice: onIssueInvoice,
              onEdit: onEdit,
              onDelete: onDelete,
            ),
          )
        else if (onOpenInvoice != null)
          Padding(
            padding: const EdgeInsets.all(AppSizes.pageGutter),
            child: _ActionButton(
              label:
                  '${AppStrings.invoiceOpen} ${movement.invoice?.number ?? ''}',
              icon: Icons.receipt_long_outlined,
              background: AppColors.primary,
              foreground: AppColors.surface,
              onTap: onOpenInvoice!,
            ),
          ),
      ],
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({required this.amount, required this.color});

  final MovementAmountView amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: amount.signedAmount,
                  style: UI.typography
                      .amount(const TextStyle(fontSize: 28))
                      .copyWith(color: color),
                ),
                if (amount.unit != null)
                  TextSpan(
                    text: ' ${amount.unit}',
                    style: UI.typography
                        .heading(const TextStyle(fontSize: 22))
                        .copyWith(color: color),
                  ),
              ],
            ),
            textDirection: TextDirection.ltr,
          ),
          if (amount.equivalent != null) ...[
            const SizedBox(height: 4),
            Text(
              amount.equivalent!,
              textDirection: TextDirection.ltr,
              style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
            ),
          ],
        ],
      ),
    );
  }
}

class _RateCard extends StatelessWidget {
  const _RateCard({required this.rate});

  final int rate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Text(
            AppStrings.movementExchangeRateUsed,
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              formatExchangeRate(rate),
              textAlign: TextAlign.left,
              textDirection: TextDirection.ltr,
              style: UI.typography.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _FactsCard extends StatelessWidget {
  const _FactsCard({required this.movement});

  final TransactionModel movement;

  @override
  Widget build(BuildContext context) {
    final category =
        movement.categoryLabel?.trim() ?? movement.category?.trim() ?? '';
    final customer = movement.customer?.name.trim() ?? '';

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          _FactRow(
            label: AppStrings.movementTypeLabel,
            value: movementTypeLabel(movementTypeFromCode(movement.type)),
          ),
          if (category.isNotEmpty) ...[
            const SizedBox(height: 14),
            _FactRow(
              label: AppStrings.movementCategoryLabel,
              value: category,
            ),
          ],
          const SizedBox(height: 14),
          _FactRow(
            label: AppStrings.movementPaymentMethodLabel,
            value: _paymentLabel(
              paymentMethodFromCode(movement.paymentMethod),
            ),
          ),
          if (customer.isNotEmpty) ...[
            const SizedBox(height: 14),
            _FactRow(
              label: AppStrings.movementCustomerLabel,
              value: customer,
            ),
          ],
          const SizedBox(height: 14),
          _FactRow(
            label: AppStrings.movementDateLabel,
            value: formatMovementDetailsDate(movement.occurredAt),
          ),
        ],
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.left,
            style: UI.typography.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class _SentenceCard extends StatelessWidget {
  const _SentenceCard({required this.sentence});

  final String sentence;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.primaryTint,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Text(
        '«$sentence»',
        style: UI.typography.bodyMedium.copyWith(color: AppColors.primary),
      ),
    );
  }
}

class _DetailsActions extends StatelessWidget {
  const _DetailsActions({
    required this.showIssueInvoice,
    required this.onIssueInvoice,
    required this.onEdit,
    required this.onDelete,
  });

  final bool showIssueInvoice;
  final VoidCallback onIssueInvoice;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showIssueInvoice) ...[
          _ActionButton(
            label: AppStrings.movementIssueInvoice,
            icon: Icons.receipt_long_outlined,
            background: AppColors.primary,
            foreground: AppColors.surface,
            onTap: onIssueInvoice,
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: _ActionButton(
                label: AppStrings.movementDelete,
                icon: Icons.delete_outline,
                background: AppColors.surface,
                foreground: AppColors.accent,
                borderColor: AppColors.accent,
                onTap: onDelete,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ActionButton(
                label: AppStrings.movementEdit,
                icon: Icons.edit_outlined,
                background: AppColors.surface,
                foreground: AppColors.ink,
                borderColor: AppColors.line,
                onTap: onEdit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.borderColor,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final Color? borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.controlHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppSizes.radius),
          border: borderColor == null
              ? null
              : Border.all(color: borderColor!, width: AppSizes.focusBorderWidth),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: foreground, size: UI.sizes.iconSm),
            const SizedBox(width: 8),
            Text(
              label,
              style: UI.typography
                  .heading(const TextStyle(fontSize: 16))
                  .copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}

String _paymentLabel(PaymentMethod method) => switch (method) {
      PaymentMethod.cash => AppStrings.movementPayCash,
      PaymentMethod.credit => AppStrings.movementPayCredit,
    };
