import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_cancel_sheet.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_details_body.dart';
import 'package:daftare/features/invoices/presentation/widgets/shared/invoices_load_error.dart';

void openInvoiceDetails(BuildContext context, int id) {
  final invoicesBloc = context.read<InvoicesBloc>();
  invoicesBloc.add(InvoiceDetailsRequested(id));
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: invoicesBloc),
          BlocProvider.value(value: context.read<DashboardBloc>()),
          BlocProvider.value(value: context.read<MovementsBloc>()),
          BlocProvider.value(value: context.read<CustomersListBloc>()),
        ],
        child: InvoiceDetailsPage(id: id),
      ),
    ),
  );
}

class InvoiceDetailsPage extends StatelessWidget {
  const InvoiceDetailsPage({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<InvoicesBloc, InvoicesState>(
          listenWhen: (previous, current) {
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage;
            final cancelled = current.success == InvoicesSuccess.cancelled &&
                previous.success != current.success;
            return failed || cancelled;
          },
          listener: (context, state) {
            final message = state.errorMessage;
            if (message != null && message.isNotEmpty) {
              ToastificationUtil.error(message);
            }
            if (state.success == InvoicesSuccess.cancelled) {
              context.read<DashboardBloc>().add(const DashboardRefreshed());
              context.read<MovementsBloc>().add(const MovementsRefreshed());
              context
                  .read<CustomersListBloc>()
                  .add(const CustomersRefreshed());
            }
          },
          builder: (context, state) {
            final invoice = state.selectedInvoice;
            final shop = state.shop;
            if (invoice == null || invoice.id != id || shop == null) {
              if (state.detailsError != null) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: InvoicesLoadError(
                    message: state.detailsError!,
                    onRetry: () => context
                        .read<InvoicesBloc>()
                        .add(InvoiceDetailsRequested(id)),
                  ),
                );
              }
              return const Center(child: CircularProgressIndicator());
            }
            return InvoiceDetailsBody(
              invoice: invoice,
              shop: shop,
              onBack: () => Navigator.of(context).pop(),
              onCancel: () => _confirmCancel(context, invoice),
            );
          },
        ),
      ),
    );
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
            .add(InvoiceCancelRequested(invoice.id)),
      ),
    );
  }
}
