import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/home/helpers/daily_summary.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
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
import 'package:daftare/features/home/presentation/widgets/new_movement/manual_movement_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/new_movement_sheet.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';
import 'package:daftare/features/settings/presentation/pages/settings_page.dart';

/// Number of movements listed on the home screen before "عرض الكل".
const int homeRecentMovementsCount = 5;

/// The home tab: today's totals and the latest movements.
class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      buildWhen: (previous, current) =>
          previous.profile.shopName != current.profile.shopName,
      builder: (context, settingsState) {
        return BlocBuilder<MovementsBloc, MovementsState>(
          builder: (context, state) {
            final movements = state.movements;
            final summary = dailySummaryFromTransactions(movements);

            return SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.all(AppSizes.pageGutter),
                children: [
                  HomeHeader(
                    shopName: settingsState.profile.shopName,
                    onSettingsTap: () => openSettings(context),
                  ),
                  const SizedBox(height: 16),
                  const ExchangeRateBanner(),
                  const SizedBox(height: 16),
                  DailyProfitCard(summary: summary),
                  const SizedBox(height: 24),
                  if (movements.isEmpty)
                    const EmptyMovementsCard()
                  else
                    RecentMovementsSection(
                      movements:
                          movements.take(homeRecentMovementsCount).toList(),
                      voicePathFor: state.voicePathFor,
                      onMovementTap: (movement) =>
                          openMovementDetails(context, movement),
                      onEdit: (movement) => showManualMovementSheet(
                        context,
                        draft: ManualMovementDraft.fromMovement(
                          movement,
                          voicePath: state.voicePathFor(movement.id),
                        ),
                        onSaved: (updated, voicePath) => context
                            .read<MovementsBloc>()
                            .add(
                              MovementSaveRequested(
                                updated,
                                voicePath: voicePath,
                              ),
                            ),
                      ),
                      onDelete: (movement) => context
                          .read<MovementsBloc>()
                          .add(MovementDeleteRequested(movement.id)),
                      onShowAll: () {
                        final bloc = context.read<MovementsBloc>();
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => BlocProvider.value(
                              value: bloc,
                              child: const AllMovementsPage(),
                            ),
                          ),
                        );
                      },
                    ),
                  const SizedBox(height: 24),
                  Center(
                    child: BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
                      buildWhen: (previous, current) =>
                          previous.hasSavedRate != current.hasSavedRate,
                      builder: (context, rateState) {
                        final rate = rateState.sypPerUsd;
                        return UIButton.primary(
                          label: AppStrings.newMovement,
                          onPressed: rate == null
                              ? null
                              : () => showNewMovementSheet(
                                    context,
                                    exchangeRateSyp: rate,
                                    onSaved: (movement, voicePath) => context
                                        .read<MovementsBloc>()
                                        .add(
                                          MovementSaveRequested(
                                            movement,
                                            voicePath: voicePath,
                                          ),
                                        ),
                                  ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
