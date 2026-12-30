import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/pagination/app_pagination_loading.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_state.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_account_actions.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_account_header.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_balance_card.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_delete_sheet.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_statement_empty.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_statement_row.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/edit_customer_sheet.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/receive_payment_form.dart';
import 'package:daftare/features/customers/presentation/widgets/shared/customers_load_error.dart';

Future<void> openCustomerAccount(BuildContext context, int customerId) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => BlocProvider(
        create: (_) => di<CustomerDetailsBloc>()
          ..add(CustomerDetailsRequested(customerId)),
        child: const CustomerAccountPage(),
      ),
    ),
  );
}

class CustomerAccountPage extends StatefulWidget {
  const CustomerAccountPage({super.key});

  @override
  State<CustomerAccountPage> createState() => _CustomerAccountPageState();
}

class _CustomerAccountPageState extends State<CustomerAccountPage> {
  final _scrollController = ScrollController();
  String? _shownError;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final fillsViewport = position.maxScrollExtent > 0;
    if (fillsViewport && position.pixels < position.maxScrollExtent * 0.9) {
      return;
    }
    context
        .read<CustomerDetailsBloc>()
        .add(const CustomerStatementLoadMoreRequested());
  }

  void _loadMoreIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onScroll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<CustomerDetailsBloc, CustomerDetailsState>(
          listenWhen: (previous, current) {
            final deleted =
                current.success == CustomerDetailsSuccess.deleted &&
                    previous.success != current.success;
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage &&
                current.hasLoaded &&
                !previous.isPaying &&
                !previous.isUpdating;
            final pageChanged = current.statement != previous.statement ||
                current.hasMoreStatement != previous.hasMoreStatement ||
                current.isLoadingMore != previous.isLoadingMore;
            return deleted || failed || pageChanged;
          },
          listener: (context, state) {
            if (state.success == CustomerDetailsSuccess.deleted) {
              Navigator.of(context).pop();
              return;
            }
            final message = state.errorMessage;
            if (message != null &&
                message.isNotEmpty &&
                message != _shownError) {
              _shownError = message;
              ToastificationUtil.error(message);
            }
            if (message == null) _shownError = null;
            if (state.hasMoreStatement &&
                !state.isLoadingMore &&
                state.errorMessage == null) {
              _loadMoreIfNeeded();
            }
          },
          builder: (context, state) {
            return CustomerAccountContent(
              state: state,
              scrollController: _scrollController,
              onBack: () => Navigator.of(context).pop(),
              onRetry: () => context
                  .read<CustomerDetailsBloc>()
                  .add(const CustomerDetailsRetryRequested()),
              onDelete: (customer) => _confirmDelete(context, customer),
              onRecordPayment: (customer) => _openPayment(context, customer),
              onEdit: (customer) => _openEdit(context, customer),
            );
          },
        ),
      ),
    );
  }

  void _openPayment(BuildContext context, CustomerModel customer) {
    final detailsBloc = context.read<CustomerDetailsBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.recordPayment,
      subtitle: customer.name,
      child: BlocProvider.value(
        value: detailsBloc,
        child: ReceivePaymentForm(customer: customer),
      ),
    );
  }

  void _openEdit(BuildContext context, CustomerModel customer) {
    final detailsBloc = context.read<CustomerDetailsBloc>();
    AppBottomSheet.show(
      context,
      title: AppStrings.editCustomerTitle,
      subtitle: AppStrings.editCustomerSubtitle,
      child: BlocProvider.value(
        value: detailsBloc,
        child: EditCustomerSheet(customer: customer),
      ),
    );
  }

  void _confirmDelete(BuildContext context, CustomerModel customer) {
    AppBottomSheet.show(
      context,
      title: '${AppStrings.customerDeleteTitlePrefix} ${customer.name}'
          '${AppStrings.customerDeleteTitleSuffix}',
      subtitle:
          customerOwes(customer) ? '' : AppStrings.customerDeleteConfirmBody,
      child: CustomerDeleteSheet(
        customer: customer,
        onRecordPayment: () => _openPayment(context, customer),
        onDelete: () => context
            .read<CustomerDetailsBloc>()
            .add(const CustomerDeleteRequested()),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }
}

class CustomerAccountContent extends StatelessWidget {
  const CustomerAccountContent({
    required this.state,
    required this.scrollController,
    required this.onBack,
    required this.onRetry,
    required this.onDelete,
    required this.onRecordPayment,
    required this.onEdit,
    super.key,
  });

  final CustomerDetailsState state;
  final ScrollController scrollController;
  final VoidCallback onBack;
  final VoidCallback onRetry;
  final ValueChanged<CustomerModel> onDelete;
  final ValueChanged<CustomerModel> onRecordPayment;
  final ValueChanged<CustomerModel> onEdit;

  @override
  Widget build(BuildContext context) {
    final customer = state.customer;
    if (state.isLoading && customer == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (customer == null) {
      return Padding(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        child: CustomersLoadError(
          message: state.errorMessage ?? AppStrings.toastSomethingWentWrong,
          onRetry: onRetry,
        ),
      );
    }

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      children: [
        CustomerAccountHeader(
          customer: customer,
          onBack: onBack,
          onDelete: () => onDelete(customer),
        ),
        const SizedBox(height: 20),
        CustomerBalanceCard(
          balanceCents: usdCentsFromDecimal(customer.balanceUsd),
        ),
        const SizedBox(height: 12),
        CustomerAccountActions(
          owesMoney: customerOwes(customer),
          onRecordPayment: () => onRecordPayment(customer),
          onEdit: () => onEdit(customer),
        ),
        const SizedBox(height: 20),
        Text(
          AppStrings.customerStatementTitle,
          style: UI.typography.titleMedium,
        ),
        const SizedBox(height: 12),
        if (state.statement.isEmpty)
          const CustomerStatementEmpty()
        else ...[
          for (final transaction in state.statement) ...[
            CustomerStatementRow(transaction: transaction),
            const SizedBox(height: 12),
          ],
          if (state.isLoadingMore) const AppPaginationLoading(),
        ],
      ],
    );
  }
}
