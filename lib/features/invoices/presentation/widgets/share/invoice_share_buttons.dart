import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_share.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';

class InvoiceShareButtons extends StatefulWidget {
  const InvoiceShareButtons({
    required this.invoice,
    this.shop,
    super.key,
  });

  final InvoiceModel invoice;
  final ShopModel? shop;

  @override
  State<InvoiceShareButtons> createState() => _InvoiceShareButtonsState();
}

class _InvoiceShareButtonsState extends State<InvoiceShareButtons> {
  var _sharing = false;
  var _exporting = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: UIButton.primary(
            label: AppStrings.shareWhatsApp,
            expanded: true,
            isLoading: _sharing,
            onPressed: _sharing ? null : _shareOnWhatsApp,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: UIButton.outlined(
            label: AppStrings.exportPdf,
            expanded: true,
            isLoading: _exporting,
            onPressed: _exporting ? null : _exportPdf,
          ),
        ),
      ],
    );
  }

  Future<void> _shareOnWhatsApp() async {
    setState(() => _sharing = true);
    final details = await _loadDetails();
    if (!mounted) return;
    if (details == null) {
      setState(() => _sharing = false);
      return;
    }
    final opened = await openInvoiceOnWhatsApp(details.invoice);
    if (!mounted) return;
    setState(() => _sharing = false);
    if (opened) return;
    _showFailure(AppStrings.invoiceWhatsAppUnavailable);
  }

  Future<void> _exportPdf() async {
    setState(() => _exporting = true);
    final details = await _loadDetails();
    if (!mounted) return;
    if (details == null) {
      setState(() => _exporting = false);
      return;
    }
    final exported = await exportInvoicePdf(details.invoice, details.shop);
    if (!mounted) return;
    setState(() => _exporting = false);
    if (exported) return;
    _showFailure(AppStrings.invoicePdfFailed);
  }

  Future<({InvoiceModel invoice, ShopModel shop})?> _loadDetails() async {
    final givenShop = widget.shop;
    if (givenShop != null) {
      return (invoice: widget.invoice, shop: givenShop);
    }

    final bloc = context.read<InvoicesBloc>();
    final already = bloc.state;
    if (!already.isLoadingDetails &&
        already.selectedInvoice?.id == widget.invoice.id &&
        already.shop != null) {
      return (invoice: already.selectedInvoice!, shop: already.shop!);
    }

    bloc.add(InvoiceDetailsRequested(widget.invoice.id));
    final state = await bloc.stream.firstWhere(
      (current) =>
          !current.isLoadingDetails &&
          ((current.selectedInvoice?.id == widget.invoice.id &&
                  current.shop != null) ||
              current.detailsError != null),
    );
    if (!mounted) return null;
    final invoice = state.selectedInvoice;
    final shop = state.shop;
    if (invoice == null || shop == null) {
      final message = state.detailsError;
      if (message != null && message.isNotEmpty) {
        ToastificationUtil.error(message);
      }
      return null;
    }
    return (invoice: invoice, shop: shop);
  }

  void _showFailure(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
