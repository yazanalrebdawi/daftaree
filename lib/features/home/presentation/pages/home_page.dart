import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:daftare/core/constants/app_assets.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_state.dart';
import 'package:daftare/features/customers/presentation/pages/customers_page.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/pages/home_dashboard_page.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_undo_listener.dart';
import 'package:daftare/features/home/presentation/widgets/navigation/home_nav_icon.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/pages/invoices_page.dart';
import 'package:daftare/features/reports/presentation/pages/reports_page.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';

/// Hosts the bottom navigation. The app is RTL, so destinations are listed
/// from the start side: home first, reports last, as shown in the design.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  late final MovementsBloc _movementsBloc;
  late final CustomersBloc _customersBloc;
  late final InvoicesBloc _invoicesBloc;
  late final ExchangeRateBloc _exchangeRateBloc;
  late final SettingsBloc _settingsBloc;

  @override
  void initState() {
    super.initState();
    _movementsBloc = MovementsBloc();
    _customersBloc = CustomersBloc();
    _invoicesBloc = InvoicesBloc();
    _exchangeRateBloc = ExchangeRateBloc();
    _settingsBloc = SettingsBloc();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _movementsBloc),
        BlocProvider.value(value: _customersBloc),
        BlocProvider.value(value: _invoicesBloc),
        BlocProvider.value(value: _exchangeRateBloc),
        BlocProvider.value(value: _settingsBloc),
      ],
      child: Scaffold(
        body: MovementUndoListener(
          child: BlocBuilder<CustomersBloc, CustomersState>(
            builder: (context, customersState) {
              final owingCustomers =
                  customersState.customers.where(customerOwes);
              final totalDebtsCents = usdCentsFromDecimal(
                owingCustomers.fold<Decimal>(
                  Decimal.zero,
                  (sum, customer) => sum + customer.balanceUsd,
                ),
              );
              return IndexedStack(
                index: _selectedIndex,
                children: [
                  const HomeDashboardPage(),
                  CustomersPage(customers: customersState.customers),
                  const InvoicesPage(),
                  ReportsPage(
                    totalDebtsCents: totalDebtsCents,
                    owingCount: owingCustomers.length,
                  ),
                ],
              );
            },
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.primaryTint,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: [
            _destination(AppAssets.iconHomeVector, AppStrings.navHome),
            _destination(
              AppAssets.iconCustomersVector,
              AppStrings.navCustomers,
            ),
            _destination(AppAssets.iconInvoicesVector, AppStrings.navInvoices),
            _destination(AppAssets.iconReportsVector, AppStrings.navReports),
          ],
        ),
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

  @override
  void dispose() {
    _movementsBloc.close();
    _customersBloc.close();
    _invoicesBloc.close();
    _exchangeRateBloc.close();
    _settingsBloc.close();
    super.dispose();
  }
}
