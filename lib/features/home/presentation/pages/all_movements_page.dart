import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/pagination/app_pagination_loading.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/home/helpers/movement_list_filter.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_day_section.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_filter_button.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_filter_sheet.dart';
import 'package:daftare/features/home/presentation/pages/movement_details_page.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_undo_listener.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/manual_movement_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/shared/home_load_error.dart';

class AllMovementsPage extends StatefulWidget {
  const AllMovementsPage({super.key});

  @override
  State<AllMovementsPage> createState() => _AllMovementsPageState();
}

class _AllMovementsPageState extends State<AllMovementsPage> {
  final _scrollController = ScrollController();
  String? _shownError;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<MovementsBloc>().add(const MovementsRequested());
    context.read<CustomersListBloc>().add(const CustomersRequested());
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final fillsViewport = position.maxScrollExtent > 0;
    if (fillsViewport && position.pixels < position.maxScrollExtent * 0.9) {
      return;
    }
    context.read<MovementsBloc>().add(const MovementsLoadMoreRequested());
  }

  void _loadMoreIfNeeded() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onScroll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MovementUndoListener(
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<MovementsBloc, MovementsState>(
            listenWhen: (previous, current) {
              final failed = current.errorMessage != null &&
                  current.errorMessage != previous.errorMessage &&
                  current.hasLoaded;
              final pageChanged = current.movements != previous.movements ||
                  current.hasMore != previous.hasMore ||
                  current.isLoadingMore != previous.isLoadingMore;
              final saved = current.success != previous.success &&
                  current.success != null;
              return failed || pageChanged || saved;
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
              if (state.success != null) {
                context
                    .read<DashboardBloc>()
                    .add(const DashboardRefreshed());
                context
                    .read<CustomersListBloc>()
                    .add(const CustomersRefreshed());
              }
              if (state.hasMore &&
                  !state.isLoadingMore &&
                  state.errorMessage == null) {
                _loadMoreIfNeeded();
              }
            },
            builder: (context, state) {
              return AllMovementsContent(
                state: state,
                scrollController: _scrollController,
                onBack: () => Navigator.of(context).pop(),
                onRetry: () => context
                    .read<MovementsBloc>()
                    .add(const MovementsRetryRequested()),
                onFilter: () => showMovementFilterSheet(
                  context,
                  filter: state.filter,
                  customers: context.read<CustomersListBloc>().state.customers,
                  onApply: (filter) => context
                      .read<MovementsBloc>()
                      .add(MovementsFilterChanged(filter)),
                ),
                onMovementTap: (movement) =>
                    openMovementDetails(context, movement),
                onEdit: (movement) => showManualMovementSheet(
                  context,
                  draft: ManualMovementDraft.fromMovement(
                    movement,
                    voicePath: state.voicePathFor(movement.id),
                  ),
                ),
                onDelete: (movement) => context
                    .read<MovementsBloc>()
                    .add(MovementDeleteRequested(movement)),
              );
            },
          ),
        ),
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

class AllMovementsContent extends StatelessWidget {
  const AllMovementsContent({
    required this.state,
    required this.scrollController,
    required this.onBack,
    required this.onRetry,
    required this.onFilter,
    required this.onMovementTap,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final MovementsState state;
  final ScrollController scrollController;
  final VoidCallback onBack;
  final VoidCallback onRetry;
  final VoidCallback onFilter;
  final ValueChanged<TransactionModel> onMovementTap;
  final ValueChanged<TransactionModel> onEdit;
  final ValueChanged<TransactionModel> onDelete;

  @override
  Widget build(BuildContext context) {
    final groups = groupMovementsByDay(state.movements);

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      children: [
        _AllMovementsHeader(
          filterActive: state.filter.isActive,
          onBack: onBack,
          onFilter: onFilter,
        ),
        const SizedBox(height: 16),
        if (state.isLoading && !state.hasLoaded)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (!state.hasLoaded && state.errorMessage != null)
          HomeLoadError(
            message: state.errorMessage!,
            onRetry: onRetry,
          )
        else if (groups.isEmpty)
          const _EmptyFilterMessage()
        else ...[
          for (final group in groups)
            MovementDaySection(
              day: group.day,
              movements: group.movements,
              netCents: group.netCents,
              onMovementTap: onMovementTap,
              voicePathFor: state.voicePathFor,
              onEdit: onEdit,
              onDelete: onDelete,
            ),
          if (state.isLoadingMore) const AppPaginationLoading(),
        ],
      ],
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
