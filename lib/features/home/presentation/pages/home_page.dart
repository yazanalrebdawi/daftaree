import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_assets.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';
import 'package:daftare/features/customers/presentation/pages/customers_page.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/pages/home_dashboard_page.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_undo_listener.dart';
import 'package:daftare/features/home/presentation/widgets/navigation/home_nav_icon.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/pages/invoices_page.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_event.dart';
import 'package:daftare/features/reports/presentation/pages/reports_page.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';

/// Hosts the bottom navigation. The app is RTL, so destinations are listed
/// from the start side: home first, reports last, as shown in the design.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  late final DashboardBloc _dashboardBloc;
  late final MovementsBloc _movementsBloc;
  late final CustomersListBloc _customersListBloc;
  late final InvoicesBloc _invoicesBloc;
  late final ReportsBloc _reportsBloc;
  late final ExchangeRateBloc _exchangeRateBloc;
  late final SettingsBloc _settingsBloc;

  @override
  void initState() {
    super.initState();
    _dashboardBloc = di<DashboardBloc>()..add(const DashboardRequested());
    _movementsBloc = di<MovementsBloc>();
    _customersListBloc = di<CustomersListBloc>()
      ..add(const CustomersRequested());
    _invoicesBloc = di<InvoicesBloc>()..add(const InvoicesRequested());
    _reportsBloc = di<ReportsBloc>()..add(const ReportsRequested());
    _exchangeRateBloc = di<ExchangeRateBloc>()
      ..add(const ExchangeRateRequested());
    _settingsBloc = di<SettingsBloc>()..add(const SettingsRequested());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _dashboardBloc),
        BlocProvider.value(value: _movementsBloc),
        BlocProvider.value(value: _customersListBloc),
        BlocProvider.value(value: _invoicesBloc),
        BlocProvider.value(value: _reportsBloc),
        BlocProvider.value(value: _exchangeRateBloc),
        BlocProvider.value(value: _settingsBloc),
      ],
      child: Scaffold(
        body: MovementUndoListener(
          child: BlocBuilder<CustomersListBloc, CustomersListState>(
            buildWhen: (previous, current) => previous.summary != current.summary,
            builder: (context, customersState) {
              final summary = customersState.summary;
              return IndexedStack(
                index: _selectedIndex,
                children: [
                  const HomeDashboardPage(),
                  const CustomersPage(),
                  const InvoicesPage(),
                  ReportsPage(
                    owingCount: summary?.owingCount ?? 0,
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
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
            if (index == 3) {
              _reportsBloc.add(
                _reportsBloc.state.hasLoaded
                    ? const ReportsRefreshed()
                    : const ReportsRequested(),
              );
            }
          },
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
    _dashboardBloc.close();
    _movementsBloc.close();
    _customersListBloc.close();
    _invoicesBloc.close();
    _reportsBloc.close();
    _exchangeRateBloc.close();
    _settingsBloc.close();
    super.dispose();
  }
}
