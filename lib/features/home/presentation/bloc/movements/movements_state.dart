import 'package:equatable/equatable.dart';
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

/// Today's movements, newest first. Nothing is stored beyond this session.
class MovementsState extends Equatable {
  const MovementsState({
    this.movements = const [],
    this.voicePaths = const {},
    this.undo,
    this.undoToken = 0,
  });

  final List<TransactionModel> movements;

  /// Session recordings keyed by movement id. Not part of the API model.
  final Map<int, String> voicePaths;

  /// The latest delete, until it is undone or the countdown ends.
  final MovementUndo? undo;
  final int undoToken;

  String? voicePathFor(int id) => voicePaths[id];

  @override
  List<Object?> get props => [movements, voicePaths, undo, undoToken];
}
