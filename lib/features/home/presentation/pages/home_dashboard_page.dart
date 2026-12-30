import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_state.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_event.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/home/presentation/pages/all_movements_page.dart';
import 'package:daftare/features/home/presentation/pages/movement_details_page.dart';
import 'package:daftare/features/home/presentation/widgets/dashboard/daily_profit_card.dart';
import 'package:daftare/features/home/presentation/widgets/dashboard/empty_movements_card.dart';
import 'package:daftare/features/home/presentation/widgets/dashboard/home_header.dart';
import 'package:daftare/features/home/presentation/widgets/dashboard/recent_movements_section.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_banner.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_form.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/manual_movement_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/new_movement_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/shared/home_load_error.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';
import 'package:daftare/features/settings/presentation/pages/settings_page.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// The home tab: today's totals and the latest movements.
class HomeDashboardPage extends StatefulWidget {
  const HomeDashboardPage({super.key});

  @override
  State<HomeDashboardPage> createState() => _HomeDashboardPageState();
}

class _HomeDashboardPageState extends State<HomeDashboardPage> {
  var _askedForRate = false;
  String? _shownError;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      buildWhen: (previous, current) =>
          previous.profile?.shopName != current.profile?.shopName,
      builder: (context, settingsState) {
        return BlocConsumer<DashboardBloc, DashboardState>(
          listenWhen: (previous, current) {
            final loaded = !previous.hasLoaded && current.hasLoaded;
            final failed = current.errorMessage != null &&
                current.errorMessage != previous.errorMessage &&
                current.hasLoaded;
            return loaded || failed;
          },
          listener: (context, state) {
            final message = state.errorMessage;
            if (message != null &&
                message.isNotEmpty &&
                message != _shownError) {
              _shownError = message;
              ToastificationUtil.error(message);
            }
            if (message == null) _shownError = null;
            if (!_askedForRate &&
                state.hasLoaded &&
                state.dashboard?.exchangeRate == null) {
              _askedForRate = true;
              showExchangeRateSheet(context);
            }
          },
          builder: (context, dashboardState) {
            return BlocListener<ExchangeRateBloc, ExchangeRateState>(
              listenWhen: (previous, current) =>
                  !previous.saved && current.saved,
              listener: (context, state) {
                context
                    .read<DashboardBloc>()
                    .add(const DashboardRefreshed());
                context
                    .read<ExchangeRateBloc>()
                    .add(const ExchangeRateRefreshed());
              },
              child: BlocConsumer<MovementsBloc, MovementsState>(
              listenWhen: (previous, current) =>
                  current.success != previous.success &&
                  current.success != null,
              listener: (context, state) {
                context
                    .read<DashboardBloc>()
                    .add(const DashboardRefreshed());
                context
                    .read<CustomersListBloc>()
                    .add(const CustomersRefreshed());
                if (context.read<MovementsBloc>().state.hasLoaded) {
                  context
                      .read<MovementsBloc>()
                      .add(const MovementsRefreshed());
                }
              },
              buildWhen: (previous, current) =>
                  previous.voicePaths != current.voicePaths ||
                  previous.undo?.movement.id != current.undo?.movement.id,
              builder: (context, movementsState) {
                return HomeDashboardContent(
                  shopName: settingsState.profile?.shopName ?? '',
                  dashboardState: dashboardState,
                  hiddenMovementId: movementsState.undo?.movement.id,
                  voicePathFor: movementsState.voicePathFor,
                  onRetry: () => context
                      .read<DashboardBloc>()
                      .add(const DashboardRetryRequested()),
                  onMovementTap: (movement) =>
                      openMovementDetails(context, movement),
                  onEdit: (movement) => showManualMovementSheet(
                    context,
                    draft: ManualMovementDraft.fromMovement(
                      movement,
                      voicePath: movementsState.voicePathFor(movement.id),
                    ),
                  ),
                  onDelete: (movement) => context
                      .read<MovementsBloc>()
                      .add(MovementDeleteRequested(movement)),
                  onShowAll: () {
                    final movementsBloc = context.read<MovementsBloc>();
                    final dashboardBloc = context.read<DashboardBloc>();
                    final customersBloc = context.read<CustomersListBloc>();
                    final invoicesBloc = context.read<InvoicesBloc>();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MultiBlocProvider(
                          providers: [
                            BlocProvider.value(value: movementsBloc),
                            BlocProvider.value(value: dashboardBloc),
                            BlocProvider.value(value: customersBloc),
                            BlocProvider.value(value: invoicesBloc),
                          ],
                          child: const AllMovementsPage(),
                        ),
                      ),
                    );
                  },
                  onNewMovement: () => showNewMovementSheet(context),
                );
              },
            ),
            );
          },
        );
      },
    );
  }
}

class HomeDashboardContent extends StatelessWidget {
  const HomeDashboardContent({
    required this.shopName,
    required this.dashboardState,
    required this.hiddenMovementId,
    required this.voicePathFor,
    required this.onRetry,
    required this.onMovementTap,
    required this.onEdit,
    required this.onDelete,
    required this.onShowAll,
    required this.onNewMovement,
    super.key,
  });

  final String shopName;
  final DashboardState dashboardState;
  final int? hiddenMovementId;
  final String? Function(int id) voicePathFor;
  final VoidCallback onRetry;
  final ValueChanged<TransactionModel> onMovementTap;
  final ValueChanged<TransactionModel> onEdit;
  final ValueChanged<TransactionModel> onDelete;
  final VoidCallback onShowAll;
  final VoidCallback onNewMovement;

  @override
  Widget build(BuildContext context) {
    final recent = dashboardState.dashboard?.recentTransactions ??
        const <TransactionModel>[];
    final movements = [
      for (final movement in recent)
        if (movement.id != hiddenMovementId) movement,
    ];

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          HomeHeader(
            shopName: shopName,
            onSettingsTap: () => openSettings(context),
          ),
          const SizedBox(height: 16),
          const ExchangeRateBanner(),
          const SizedBox(height: 16),
          if (dashboardState.isLoading && !dashboardState.hasLoaded)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (!dashboardState.hasLoaded &&
              dashboardState.errorMessage != null)
            HomeLoadError(
              message: dashboardState.errorMessage!,
              onRetry: onRetry,
            )
          else ...[
            DailyProfitCard(summary: dashboardState.today),
            const SizedBox(height: 24),
            if (movements.isEmpty)
              const EmptyMovementsCard()
            else
              RecentMovementsSection(
                movements: movements,
                voicePathFor: voicePathFor,
                onMovementTap: onMovementTap,
                onEdit: onEdit,
                onDelete: onDelete,
                onShowAll: onShowAll,
              ),
            const SizedBox(height: 24),
            Center(
              child: BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
                buildWhen: (previous, current) =>
                    previous.hasSavedRate != current.hasSavedRate,
                builder: (context, rateState) {
                  return UIButton.primary(
                    label: AppStrings.newMovement,
                    onPressed:
                        rateState.hasSavedRate ? onNewMovement : null,
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
