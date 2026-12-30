import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/movement_list_filter.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:daftare/features/transactions/params/parse_text_params.dart';
import 'package:daftare/features/transactions/params/transactions_list_params.dart';

const _movementsPageSize = 20;
const _movementsParseMaxLength = 500;

/// Owns the API-backed movements list, details, parse, and save.
class MovementsBloc extends Bloc<MovementsEvent, MovementsState> {
  MovementsBloc({
    required TransactionsRepository transactionsRepository,
  })  : _transactionsRepository = transactionsRepository,
        super(const MovementsState()) {
    on<MovementsRequested>(_onRequested);
    on<MovementsRefreshed>(_onRefreshed);
    on<MovementsRetryRequested>(_onRetryRequested);
    on<MovementsLoadMoreRequested>(_onLoadMoreRequested);
    on<MovementsFilterChanged>(_onFilterChanged);
    on<MovementDetailsRequested>(_onDetailsRequested);
    on<MovementCategoriesRequested>(_onCategoriesRequested);
    on<MovementParseRequested>(_onParseRequested);
    on<MovementParseConsumed>(_onParseConsumed);
    on<MovementCreateRequested>(_onCreateRequested);
    on<MovementUpdateRequested>(_onUpdateRequested);
    on<MovementDeleteRequested>(_onDeleteRequested);
    on<MovementUndoRequested>(_onUndoRequested);
    on<MovementUndoExpired>(_onUndoExpired);
  }

  final TransactionsRepository _transactionsRepository;

  Future<void> _onRequested(
    MovementsRequested event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onRefreshed(
    MovementsRefreshed event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) return;
    await _loadFirstPage(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onRetryRequested(
    MovementsRetryRequested event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.isLoading) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onLoadMoreRequested(
    MovementsLoadMoreRequested event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.isLoading ||
        state.isLoadingMore ||
        state.isRefreshing ||
        !state.hasLoaded ||
        !state.hasMore) {
      return;
    }

    safeEmit(
      emit,
      state.copyWith(
        isLoadingMore: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _transactionsRepository.getTransactions(
      _listParams(page: state.currentPage + 1),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.loadMore');
        safeEmit(
          emit,
          state.copyWith(
            isLoadingMore: false,
            errorMessage: failure.message,
          ),
        );
      },
      (page) {
        final movements = [...state.movements, ...page.items];
        safeEmit(
          emit,
          state.copyWith(
            movements: movements,
            currentPage: state.currentPage + 1,
            total: page.items.isEmpty ? movements.length : page.meta.totalCount,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _onFilterChanged(
    MovementsFilterChanged event,
    Emitter<MovementsState> emit,
  ) async {
    safeEmit(
      emit,
      state.copyWith(
        filter: event.filter,
        clearSuccess: true,
        clearError: true,
      ),
    );
    await _loadFirstPage(emit);
  }

  Future<void> _onDetailsRequested(
    MovementDetailsRequested event,
    Emitter<MovementsState> emit,
  ) async {
    final cached = state.movementById(event.id);
    if (cached != null) {
      safeEmit(emit, state.copyWith(selected: cached, clearError: true));
    }

    final result = await _transactionsRepository.getTransaction(event.id);
    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.details');
        safeEmit(emit, state.copyWith(errorMessage: failure.message));
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            selected: response.transaction,
            movements: _replace(state.movements, response.transaction),
          ),
        );
      },
    );
  }

  Future<void> _onCategoriesRequested(
    MovementCategoriesRequested event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.categories != null) return;
    final result = await _transactionsRepository.getCategories();
    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.categories');
      },
      (categories) {
        safeEmit(emit, state.copyWith(categories: categories));
      },
    );
  }

  Future<void> _onParseRequested(
    MovementParseRequested event,
    Emitter<MovementsState> emit,
  ) async {
    final text = event.text.trim();
    if (text.isEmpty || state.isParsing) return;
    final clipped = text.length <= _movementsParseMaxLength
        ? text
        : text.substring(0, _movementsParseMaxLength);

    safeEmit(
      emit,
      state.copyWith(
        isParsing: true,
        clearParseResult: true,
        clearError: true,
      ),
    );

    final result = await _transactionsRepository.parseText(
      ParseTextParams(text: clipped),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.parse');
        safeEmit(
          emit,
          state.copyWith(isParsing: false, errorMessage: failure.message),
        );
      },
      (parsed) {
        safeEmit(
          emit,
          state.copyWith(isParsing: false, parseResult: parsed),
        );
      },
    );
  }

  void _onParseConsumed(
    MovementParseConsumed event,
    Emitter<MovementsState> emit,
  ) {
    safeEmit(emit, state.copyWith(clearParseResult: true));
  }

  Future<void> _onCreateRequested(
    MovementCreateRequested event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.isSaving) return;

    safeEmit(
      emit,
      state.copyWith(isSaving: true, clearSuccess: true, clearError: true),
    );

    final result =
        await _transactionsRepository.createTransaction(event.params);

    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.create');
        safeEmit(
          emit,
          state.copyWith(isSaving: false, errorMessage: failure.message),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            movements: [response.transaction, ...state.movements],
            selected: response.transaction,
            voicePaths: _voicePaths(
              response.transaction.id,
              event.voicePath,
            ),
            total: state.total + 1,
            isSaving: false,
            success: MovementsSuccess.created,
          ),
        );
      },
    );
  }

  Future<void> _onUpdateRequested(
    MovementUpdateRequested event,
    Emitter<MovementsState> emit,
  ) async {
    if (state.isSaving) return;

    safeEmit(
      emit,
      state.copyWith(isSaving: true, clearSuccess: true, clearError: true),
    );

    final result = await _transactionsRepository.updateTransaction(
      event.id,
      event.params,
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.update');
        safeEmit(
          emit,
          state.copyWith(isSaving: false, errorMessage: failure.message),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            movements: _replace(state.movements, response.transaction),
            selected: response.transaction,
            voicePaths: _voicePaths(event.id, event.voicePath),
            isSaving: false,
            success: MovementsSuccess.updated,
          ),
        );
      },
    );
  }

  void _onDeleteRequested(
    MovementDeleteRequested event,
    Emitter<MovementsState> emit,
  ) {
    if (event.movement.invoice != null) return;

    final index =
        state.movements.indexWhere((item) => item.id == event.movement.id);
    final token = state.undoToken + 1;
    final voicePaths = Map<int, String>.of(state.voicePaths)
      ..remove(event.movement.id);
    safeEmit(
      emit,
      state.copyWith(
        movements: [
          for (final movement in state.movements)
            if (movement.id != event.movement.id) movement,
        ],
        voicePaths: voicePaths,
        undo: MovementUndo(
          movement: event.movement,
          index: index < 0 ? 0 : index,
          token: token,
          voicePath: state.voicePaths[event.movement.id],
        ),
        undoToken: token,
        clearSelected: state.selected?.id == event.movement.id,
        clearSuccess: true,
        clearError: true,
      ),
    );
  }

  void _onUndoRequested(
    MovementUndoRequested event,
    Emitter<MovementsState> emit,
  ) {
    final undo = state.undo;
    if (undo == null || undo.token != event.token) return;
    final movements = List<TransactionModel>.of(state.movements);
    final index = undo.index.clamp(0, movements.length);
    movements.insert(index, undo.movement);
    final voicePaths = Map<int, String>.of(state.voicePaths);
    final voicePath = undo.voicePath;
    if (voicePath != null) {
      voicePaths[undo.movement.id] = voicePath;
    }
    safeEmit(
      emit,
      state.copyWith(
        movements: movements,
        voicePaths: voicePaths,
        clearUndo: true,
      ),
    );
  }

  Future<void> _onUndoExpired(
    MovementUndoExpired event,
    Emitter<MovementsState> emit,
  ) async {
    final undo = state.undo;
    if (undo == null || undo.token != event.token) return;

    safeEmit(emit, state.copyWith(clearUndo: true));

    final result =
        await _transactionsRepository.deleteTransaction(undo.movement.id);

    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.delete');
        final movements = List<TransactionModel>.of(state.movements);
        final index = undo.index.clamp(0, movements.length);
        movements.insert(index, undo.movement);
        safeEmit(
          emit,
          state.copyWith(
            movements: movements,
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        safeEmit(
          emit,
          state.copyWith(
            total: state.total > 0 ? state.total - 1 : 0,
            success: MovementsSuccess.deleted,
          ),
        );
      },
    );
  }

  Future<void> _loadFirstPage(
    Emitter<MovementsState> emit, {
    bool refreshing = false,
  }) async {
    safeEmit(
      emit,
      state.copyWith(
        isLoading: !refreshing,
        isRefreshing: refreshing,
        isLoadingMore: false,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result =
        await _transactionsRepository.getTransactions(_listParams(page: 1));

    result.fold(
      (failure) {
        Logger.logError(failure, 'MovementsBloc.load');
        safeEmit(
          emit,
          state.copyWith(
            isLoading: false,
            isRefreshing: false,
            errorMessage: failure.message,
          ),
        );
      },
      (page) {
        safeEmit(
          emit,
          state.copyWith(
            movements: page.items,
            currentPage: 1,
            total: page.meta.totalCount,
            hasLoaded: true,
            isLoading: false,
            isRefreshing: false,
          ),
        );
      },
    );
  }

  TransactionsListParams _listParams({required int page}) {
    final filter = state.filter;
    final type = filter.type;
    return TransactionsListParams(
      offset: (page - 1) * _movementsPageSize,
      pageSize: _movementsPageSize,
      type: type == null ? null : movementTypeCode(type),
      customerId: filter.customerId,
      from: filter.from == null ? null : movementFilterDate(filter.from!),
      to: filter.to == null ? null : movementFilterDate(filter.to!),
    );
  }

  List<TransactionModel> _replace(
    List<TransactionModel> movements,
    TransactionModel updated,
  ) {
    return [
      for (final movement in movements)
        if (movement.id == updated.id) updated else movement,
    ];
  }

  Map<int, String> _voicePaths(int id, String? voicePath) {
    final voicePaths = Map<int, String>.of(state.voicePaths);
    if (voicePath == null || voicePath.isEmpty) {
      voicePaths.remove(id);
    } else {
      voicePaths[id] = voicePath;
    }
    return voicePaths;
  }
}
