import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_bloc.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_cancel_sheet.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_details_body.dart';

void openInvoiceDetails(BuildContext context, String number) {
  final invoicesBloc = context.read<InvoicesBloc>();
  final customersBloc = context.read<CustomersBloc>();
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: invoicesBloc),
          BlocProvider.value(value: customersBloc),
        ],
        child: InvoiceDetailsPage(number: number),
      ),
    ),
  );
}

class InvoiceDetailsPage extends StatelessWidget {
  const InvoiceDetailsPage({required this.number, super.key});

  final String number;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<InvoicesBloc, InvoicesState>(
          builder: (context, state) {
            final invoice = _invoice(state.invoices);
            if (invoice == null) return const SizedBox.shrink();
            return InvoiceDetailsBody(
              invoice: invoice,
              onBack: () => Navigator.of(context).pop(),
              onCancel: () => _confirmCancel(context, invoice),
            );
          },
        ),
      ),
    );
  }

  InvoiceModel? _invoice(List<InvoiceModel> invoices) {
    for (final invoice in invoices) {
      if (invoice.number == number) return invoice;
    }
    return null;
  }

  void _confirmCancel(BuildContext context, InvoiceModel invoice) {
    AppBottomSheet.show(
      context,
      title: '${AppStrings.invoiceCancelAction} ${invoice.number}'
          '${AppStrings.invoiceCancelTitleSuffix}',
      subtitle: '',
      child: InvoiceCancelSheet(
        onCancel: () => context
            .read<InvoicesBloc>()
            .add(InvoiceCancelRequested(invoice.number)),
      ),
    );
  }
}
