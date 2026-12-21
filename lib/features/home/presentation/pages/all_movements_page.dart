import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/helpers/movement_list_filter.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_day_section.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_filter_button.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_filter_sheet.dart';
import 'package:daftare/features/home/presentation/pages/movement_details_page.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_undo_listener.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/manual_movement_sheet.dart';

class AllMovementsPage extends StatefulWidget {
  const AllMovementsPage({super.key});

  @override
  State<AllMovementsPage> createState() => _AllMovementsPageState();
}

class _AllMovementsPageState extends State<AllMovementsPage> {
  var _filter = const MovementListFilter();

  @override
  Widget build(BuildContext context) {
    return MovementUndoListener(
      child: Scaffold(
        body: SafeArea(
        child: BlocBuilder<MovementsBloc, MovementsState>(
          builder: (context, state) {
            final visible = applyMovementFilter(state.movements, _filter);
            final groups = groupMovementsByDay(visible);

            return ListView(
              padding: const EdgeInsets.all(AppSizes.pageGutter),
              children: [
                _AllMovementsHeader(
                  filterActive: _filter.isActive,
                  onBack: () => Navigator.of(context).pop(),
                  onFilter: () => showMovementFilterSheet(
                    context,
                    filter: _filter,
                    customers: movementCustomerNames(state.movements),
                    onApply: (filter) => setState(() => _filter = filter),
                  ),
                ),
                const SizedBox(height: 16),
                if (groups.isEmpty)
                  const _EmptyFilterMessage()
                else
                  for (final group in groups)
                    MovementDaySection(
                      day: group.day,
                      movements: group.movements,
                      netCents: group.netCents,
                      onMovementTap: (movement) =>
                          openMovementDetails(context, movement),
                      voicePathFor: state.voicePathFor,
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
                    ),
              ],
            );
          },
        ),
        ),
      ),
    );
  }
}

class _AllMovementsHeader extends StatelessWidget {
  const _AllMovementsHeader({
    required this.filterActive,
    required this.onBack,
    required this.onFilter,
  });

  final bool filterActive;
  final VoidCallback onBack;
  final VoidCallback onFilter;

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
        Expanded(
          child: Text(
            AppStrings.allMovementsTitle,
            style: UI.typography.headlineSmall,
          ),
        ),
        MovementFilterButton(active: filterActive, onTap: onFilter),
      ],
    );
  }
}

class _EmptyFilterMessage extends StatelessWidget {
  const _EmptyFilterMessage();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 48),
      child: Text(
        AppStrings.movementFilterEmpty,
        textAlign: TextAlign.center,
        style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
      ),
    );
  }
}
