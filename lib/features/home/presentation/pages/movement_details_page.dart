import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_details_body.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/manual_movement_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/shared/home_load_error.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/invoices/presentation/pages/invoice_details_page.dart';
import 'package:daftare/features/invoices/presentation/widgets/forms/issue_invoice_from_sale_form.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

void openMovementDetails(BuildContext context, TransactionModel movement) {
  final movementsBloc = context.read<MovementsBloc>();
  final dashboardBloc = context.read<DashboardBloc>();
  final customersBloc = context.read<CustomersListBloc>();
  final invoicesBloc = context.read<InvoicesBloc>();
  movementsBloc.add(MovementDetailsRequested(movement.id));
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: movementsBloc),
          BlocProvider.value(value: dashboardBloc),
          BlocProvider.value(value: customersBloc),
          BlocProvider.value(value: invoicesBloc),
        ],
        child: MovementDetailsPage(movementId: movement.id),
      ),
    ),
  );
}

class MovementDetailsPage extends StatelessWidget {
  const MovementDetailsPage({required this.movementId, super.key});

  final int movementId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<InvoicesBloc, InvoicesState>(
          listenWhen: (previous, current) =>
              current.success == InvoicesSuccess.issuedFromSale &&
              previous.success != current.success,
          listener: (context, state) {
            context
                .read<MovementsBloc>()
                .add(MovementDetailsRequested(movementId));
            context.read<DashboardBloc>().add(const DashboardRefreshed());
            final invoiceId = state.createdInvoiceId;
            if (invoiceId != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!context.mounted) return;
                openInvoiceDetails(context, invoiceId);
              });
            }
          },
          child: BlocConsumer<MovementsBloc, MovementsState>(
            listenWhen: (previous, current) =>
                current.errorMessage != null &&
                current.errorMessage != previous.errorMessage,
            listener: (context, state) {
              final message = state.errorMessage;
              if (message == null || message.isEmpty) return;
              ToastificationUtil.error(message);
            },
            builder: (context, state) {
              final movement = state.movementById(movementId);
              if (movement == null) {
                if (state.errorMessage != null) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: HomeLoadError(
                      message: state.errorMessage!,
                      onRetry: () => context
                          .read<MovementsBloc>()
                          .add(MovementDetailsRequested(movementId)),
                    ),
                  );
                }
                return const Center(child: CircularProgressIndicator());
              }
              final locked = movement.invoice != null;
              return MovementDetailsBody(
                movement: movement,
                voicePath: state.voicePathFor(movement.id),
                showActions: !locked,
                onBack: () => Navigator.of(context).pop(),
                onIssueInvoice: () => _openIssueInvoice(context, movement),
                onOpenInvoice: locked
                    ? () => openInvoiceDetails(context, movement.invoice!.id)
                    : null,
                onEdit: () => showManualMovementSheet(
                  context,
                  draft: ManualMovementDraft.fromMovement(
                    movement,
                    voicePath: state.voicePathFor(movement.id),
                  ),
                ),
                onDelete: () {
                  context
                      .read<MovementsBloc>()
                      .add(MovementDeleteRequested(movement));
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _openIssueInvoice(BuildContext context, TransactionModel movement) {
    if (movement.type != 'income' || movement.invoice != null) return;
    final invoicesBloc = context.read<InvoicesBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.invoiceFromSaleTitle,
      subtitle: AppStrings.invoiceFromSaleSubtitle,
      child: BlocProvider.value(
        value: invoicesBloc,
        child: IssueInvoiceFromSaleForm(movement: movement),
      ),
    );
  }
}

class MovementDetailsHeader extends StatelessWidget {
  const MovementDetailsHeader({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: Icon(
            Icons.arrow_back,
            color: AppColors.ink,
            size: UI.sizes.iconMd,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          AppStrings.movementDetailsTitle,
          style: UI.typography.headlineSmall,
        ),
      ],
    );
  }
}
