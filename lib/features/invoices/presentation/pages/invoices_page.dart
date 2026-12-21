import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/invoices/presentation/pages/invoice_details_page.dart';
import 'package:daftare/features/invoices/presentation/widgets/forms/new_invoice_form.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_card.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_filter_chips.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_share_section.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoices_empty_state.dart';

class InvoicesPage extends StatelessWidget {
  const InvoicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InvoicesBloc, InvoicesState>(
      builder: (context, state) {
        return _InvoicesContent(invoices: state.invoices);
      },
    );
  }
}

class _InvoicesContent extends StatefulWidget {
  const _InvoicesContent({required this.invoices});

  final List<InvoiceModel> invoices;

  @override
  State<_InvoicesContent> createState() => _InvoicesContentState();
}

class _InvoicesContentState extends State<_InvoicesContent> {
  var _filter = InvoiceListFilter.all;

  @override
  Widget build(BuildContext context) {
    final invoices = widget.invoices;
    final visible = _visible(invoices);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          _InvoicesHeader(onAdd: () => _openNewInvoice(context)),
          const SizedBox(height: 24),
          if (invoices.isEmpty)
            InvoicesEmptyState(onAdd: () => _openNewInvoice(context))
          else ...[
            InvoiceFilterChips(
              filter: _filter,
              invoices: invoices,
              onChanged: (filter) => setState(() => _filter = filter),
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  AppStrings.invoicesFilterEmpty,
                  textAlign: TextAlign.center,
                  style: UI.typography.bodyMedium.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              )
            else
              for (final invoice in visible) ...[
                GestureDetector(
                  onTap: () => openInvoiceDetails(context, invoice.number),
                  child: InvoiceCard(invoice: invoice),
                ),
                const SizedBox(height: 24),
                InvoiceShareSection(invoice: invoice),
              ],
          ],
        ],
      ),
    );
  }

  List<InvoiceModel> _visible(List<InvoiceModel> invoices) {
    return switch (_filter) {
      InvoiceListFilter.all => invoices,
      InvoiceListFilter.paid => [
          for (final invoice in invoices)
            if (invoice.status == invoiceStatusPaid) invoice,
        ],
      InvoiceListFilter.unpaid => [
          for (final invoice in invoices)
            if (invoice.status == invoiceStatusUnpaid ||
                invoice.status == invoiceStatusPartial)
              invoice,
        ],
      InvoiceListFilter.voided => [
          for (final invoice in invoices)
            if (invoice.status == invoiceStatusCancelled) invoice,
        ],
    };
  }

  void _openNewInvoice(BuildContext context) {
    AppBottomSheet.show(
      context,
      title: AppStrings.newInvoiceTitle,
      subtitle: AppStrings.newInvoiceSubtitle,
      child: NewInvoiceForm(
        onSubmit: (input) => context.read<InvoicesBloc>().add(
              InvoiceAddRequested(
                customerName: input.customerName,
                itemDescription: input.itemDescription,
                quantity: input.quantity,
                unitPriceCents: input.unitPriceCents,
                paymentMethod: input.paymentMethod,
              ),
            ),
      ),
    );
  }
}

class _InvoicesHeader extends StatelessWidget {
  const _InvoicesHeader({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.invoicesTitle,
                style: UI.typography.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.invoicesSubtitle,
                style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        UIButton.primary(
          label: AppStrings.newInvoice,
          height: 40,
          onPressed: onAdd,
        ),
      ],
    );
  }
}
