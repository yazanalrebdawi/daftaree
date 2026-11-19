import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_assets.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/features/customers/data/datasources/sample_customer_data.dart';
import 'package:daftare/features/customers/presentation/pages/customers_page.dart';
import 'package:daftare/features/home/data/datasources/sample_movement_data.dart';
import 'package:daftare/features/home/presentation/pages/home_dashboard_page.dart';
import 'package:daftare/features/home/presentation/widgets/home_nav_icon.dart';
import 'package:daftare/features/invoices/data/datasources/sample_invoice_data.dart';
import 'package:daftare/features/invoices/presentation/pages/invoices_page.dart';
import 'package:daftare/features/reports/presentation/pages/reports_page.dart';

/// Hosts the bottom navigation. The app is RTL, so destinations are listed
/// from the start side: home first, reports last, as shown in the design.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final _customers = sampleCustomers(DateTime.now());
  final _movements = sampleMovements(DateTime.now());

  int get _totalDebtsCents =>
      _customers.fold(0, (sum, customer) => sum + customer.balanceCents);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeDashboardPage(
            shopName: sampleShopName,
            sypPerUsd: sampleExchangeRateSyp,
            movements: _movements,
          ),
          CustomersPage(customers: _customers),
          const InvoicesPage(invoices: sampleInvoices),
          ReportsPage(totalDebtsCents: _totalDebtsCents),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryTint,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: [
          _destination(AppAssets.iconHomeVector, AppStrings.navHome),
          _destination(AppAssets.iconCustomersVector, AppStrings.navCustomers),
          _destination(AppAssets.iconInvoicesVector, AppStrings.navInvoices),
          _destination(AppAssets.iconReportsVector, AppStrings.navReports),
        ],
      ),
    );
  }

  NavigationDestination _destination(String asset, String label) {
    return NavigationDestination(
      icon: HomeNavIcon(asset: asset, color: AppColors.muted),
      selectedIcon: HomeNavIcon(asset: asset, color: AppColors.primary),
      label: label,
    );
  }
}
