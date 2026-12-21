import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_share.dart';

class InvoiceShareButtons extends StatefulWidget {
  const InvoiceShareButtons({required this.invoice, super.key});

  final InvoiceModel invoice;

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
    final opened = await openInvoiceOnWhatsApp(widget.invoice);
    if (!mounted) return;
    setState(() => _sharing = false);
    if (opened) return;
    _showFailure(AppStrings.invoiceWhatsAppUnavailable);
  }

  Future<void> _exportPdf() async {
    setState(() => _exporting = true);
    final exported = await exportInvoicePdf(widget.invoice);
    if (!mounted) return;
    setState(() => _exporting = false);
    if (exported) return;
    _showFailure(AppStrings.invoicePdfFailed);
  }

  void _showFailure(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
