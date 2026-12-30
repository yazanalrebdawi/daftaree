import 'package:equatable/equatable.dart';
import 'package:daftare/features/home/helpers/movement_list_filter.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:daftare/features/transactions/data/models/categories_model.dart';
import 'package:daftare/features/transactions/data/models/parse_result_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// A deleted movement that can still be put back.
class MovementUndo extends Equatable {
  const MovementUndo({
    required this.movement,
    required this.index,
    required this.token,
    this.voicePath,
  });

  final TransactionModel movement;
  final int index;
  final int token;
  final String? voicePath;

  @override
  List<Object?> get props => [token];
}

/// Movements from the API, the current filter, and form helpers.
class MovementsState extends Equatable {
  const MovementsState({
    this.movements = const [],
    this.selected,
    this.filter = const MovementListFilter(),
    this.categories,
    this.parseResult,
    this.voicePaths = const {},
    this.undo,
    this.undoToken = 0,
    this.currentPage = 1,
    this.total = 0,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.isSaving = false,
    this.isParsing = false,
    this.success,
    this.errorMessage,
  });

  final List<TransactionModel> movements;
  final TransactionModel? selected;
  final MovementListFilter filter;
  final CategoriesModel? categories;
  final ParseResultModel? parseResult;

  /// Session recordings keyed by movement id. Not part of the API model.
  final Map<int, String> voicePaths;

  /// The latest delete, until it is undone or the countdown ends.
  final MovementUndo? undo;
  final int undoToken;
  final int currentPage;
  final int total;
  final bool hasLoaded;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isRefreshing;
  final bool isSaving;
  final bool isParsing;
  final MovementsSuccess? success;
  final String? errorMessage;

  bool get hasMore => movements.length < total;

  String? voicePathFor(int id) => voicePaths[id];

  TransactionModel? movementById(int id) {
    if (selected?.id == id) return selected;
    for (final movement in movements) {
      if (movement.id == id) return movement;
    }
    return null;
  }

  MovementsState copyWith({
    List<TransactionModel>? movements,
    TransactionModel? selected,
    bool clearSelected = false,
    MovementListFilter? filter,
    CategoriesModel? categories,
    ParseResultModel? parseResult,
    bool clearParseResult = false,
    Map<int, String>? voicePaths,
    MovementUndo? undo,
    bool clearUndo = false,
    int? undoToken,
    int? currentPage,
    int? total,
    bool? hasLoaded,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isRefreshing,
    bool? isSaving,
    bool? isParsing,
    MovementsSuccess? success,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return MovementsState(
      movements: movements ?? this.movements,
      selected: clearSelected ? null : (selected ?? this.selected),
      filter: filter ?? this.filter,
      categories: categories ?? this.categories,
      parseResult:
          clearParseResult ? null : (parseResult ?? this.parseResult),
      voicePaths: voicePaths ?? this.voicePaths,
      undo: clearUndo ? null : (undo ?? this.undo),
      undoToken: undoToken ?? this.undoToken,
      currentPage: currentPage ?? this.currentPage,
      total: total ?? this.total,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isSaving: isSaving ?? this.isSaving,
      isParsing: isParsing ?? this.isParsing,
      success: clearSuccess ? null : (success ?? this.success),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        movements,
        selected,
        filter,
        categories,
        parseResult,
        voicePaths,
        undo,
        undoToken,
        currentPage,
        total,
        hasLoaded,
        isLoading,
        isLoadingMore,
        isRefreshing,
        isSaving,
        isParsing,
        success,
        errorMessage,
      ];
}
