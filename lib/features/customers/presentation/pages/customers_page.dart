import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';
import 'package:decimal/decimal.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_event.dart';
import 'package:daftare/features/customers/presentation/pages/customer_account_page.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/new_customer_form.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customer_card.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_empty_state.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_filter_chips.dart';
import 'package:daftare/features/customers/presentation/widgets/list/customers_total_card.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({required this.customers, super.key});

  final List<CustomerModel> customers;

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  String _query = '';
  CustomerListFilter _filter = CustomerListFilter.all;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final query = _query.trim();
    final searched = widget.customers
        .where((customer) => customer.name.contains(query))
        .toList();
    final owingCount = searched.where(customerOwes).length;
    final visible = _filter == CustomerListFilter.owing
        ? searched.where(customerOwes).toList()
        : searched;
    final totalOwedCents = usdCentsFromDecimal(
      widget.customers.fold<Decimal>(
        Decimal.zero,
        (sum, customer) => sum + customer.balanceUsd,
      ),
    );
    final noCustomers = widget.customers.isEmpty;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          AppPageHeader(title: AppStrings.customersTitle),
          const SizedBox(height: 24),
          CustomersTotalCard(totalOwedCents: totalOwedCents),
          if (!noCustomers) ...[
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: appInputDecoration(
                hint: AppStrings.customerSearchHint,
                suffixIcon: const Icon(Icons.search, color: AppColors.muted),
              ),
            ),
          ],
          const SizedBox(height: 16),
          CustomersFilterChips(
            filter: _filter,
            allCount: searched.length,
            owingCount: owingCount,
            onChanged: (filter) => setState(() => _filter = filter),
          ),
          const SizedBox(height: 12),
          if (noCustomers)
            CustomersEmptyState(onAdd: () => _openNewCustomer(context))
          else ...[
            for (final customer in visible) ...[
              CustomerCard(
                customer: customer,
                now: now,
                onTap: () => openCustomerAccount(context, customer),
              ),
              const SizedBox(height: 12),
            ],
            if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    _emptyMessage(query),
                    style: UI.typography.bodyMedium.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 4),
            UIButton.primary(
              label: AppStrings.addCustomer,
              expanded: true,
              backgroundColor: AppColors.primaryTint,
              foregroundColor: AppColors.primary,
              onPressed: () => _openNewCustomer(context),
            ),
          ],
        ],
      ),
    );
  }

  void _openNewCustomer(BuildContext context) {
    AppBottomSheet.show(
      context,
      title: AppStrings.newCustomerTitle,
      subtitle: AppStrings.newCustomerSubtitle,
      child: NewCustomerForm(
        onSubmit: (name, phone) => context.read<CustomersBloc>().add(
              CustomerAddRequested(name: name, phone: phone),
            ),
      ),
    );
  }

  String _emptyMessage(String query) {
    if (query.isEmpty && _filter == CustomerListFilter.owing) {
      return AppStrings.customersNoneOwing;
    }
    return AppStrings.noCustomersFound;
  }
}
