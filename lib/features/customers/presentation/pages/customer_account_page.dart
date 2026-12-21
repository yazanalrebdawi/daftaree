import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_event.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_account_actions.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_account_header.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_delete_sheet.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_balance_card.dart';
import 'package:daftare/features/customers/presentation/widgets/account/customer_statement_empty.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/receive_payment_form.dart';

void openCustomerAccount(BuildContext context, CustomerModel customer) {
  final customersBloc = context.read<CustomersBloc>();
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => BlocProvider.value(
        value: customersBloc,
        child: CustomerAccountPage(customer: customer),
      ),
    ),
  );
}

class CustomerAccountPage extends StatelessWidget {
  const CustomerAccountPage({required this.customer, super.key});

  final CustomerModel customer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          children: [
            CustomerAccountHeader(
              customer: customer,
              onBack: () => Navigator.of(context).pop(),
              onDelete: () => _confirmDelete(context),
            ),
            const SizedBox(height: 20),
            CustomerBalanceCard(
              balanceCents: usdCentsFromDecimal(customer.balanceUsd),
            ),
            const SizedBox(height: 12),
            CustomerAccountActions(
              owesMoney: customerOwes(customer),
              onRecordPayment: () => AppBottomSheet.show(
                context,
                title: AppStrings.recordPayment,
                subtitle: customer.name,
                child: ReceivePaymentForm(customer: customer),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              AppStrings.customerStatementTitle,
              style: UI.typography.titleMedium,
            ),
            const SizedBox(height: 12),
            const CustomerStatementEmpty(),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    AppBottomSheet.show(
      context,
      title: '${AppStrings.customerDeleteTitlePrefix} ${customer.name}'
          '${AppStrings.customerDeleteTitleSuffix}',
      subtitle:
          customerOwes(customer) ? '' : AppStrings.customerDeleteConfirmBody,
      child: CustomerDeleteSheet(
        customer: customer,
        onRecordPayment: () => AppBottomSheet.show(
          context,
          title: AppStrings.recordPayment,
          subtitle: customer.name,
          child: ReceivePaymentForm(customer: customer),
        ),
        onDelete: () {
          context.read<CustomersBloc>().add(
                CustomerDeleteRequested(customer.id),
              );
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
