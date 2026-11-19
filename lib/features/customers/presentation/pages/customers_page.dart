import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/domain/entities/customer.dart';
import 'package:daftare/features/customers/presentation/widgets/customer_card.dart';
import 'package:daftare/features/customers/presentation/widgets/customers_total_card.dart';
import 'package:daftare/features/customers/presentation/widgets/new_customer_form.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({required this.customers, super.key});

  final List<Customer> customers;

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final visible = widget.customers
        .where((customer) => customer.name.contains(_query.trim()))
        .toList();
    final totalOwedCents = widget.customers
        .fold<int>(0, (sum, customer) => sum + customer.balanceCents);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          AppPageHeader(title: AppStrings.customersTitle),
          const SizedBox(height: 24),
          CustomersTotalCard(totalOwedCents: totalOwedCents),
          const SizedBox(height: 16),
          TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: appInputDecoration(
              hint: AppStrings.customerSearchHint,
              suffixIcon: const Icon(Icons.search, color: AppColors.muted),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${widget.customers.length} ${AppStrings.customersCountUnit}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.muted,
                    ),
              ),
              Text(
                AppStrings.customersFilterLabel,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.muted,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final customer in visible) ...[
            CustomerCard(customer: customer, now: now),
            const SizedBox(height: 12),
          ],
          if (visible.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  AppStrings.noCustomersFound,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
            onPressed: () => AppBottomSheet.show(
              context,
              title: AppStrings.newCustomerTitle,
              subtitle: AppStrings.newCustomerSubtitle,
              child: const NewCustomerForm(),
            ),
          ),
        ],
      ),
    );
  }
}
