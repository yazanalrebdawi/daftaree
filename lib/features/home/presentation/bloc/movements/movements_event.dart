import 'package:equatable/equatable.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

sealed class MovementsEvent extends Equatable {
  const MovementsEvent();
}

/// The user saved a new movement or an edited one.
final class MovementSaveRequested extends MovementsEvent {
  const MovementSaveRequested(this.movement, {this.voicePath});

  final TransactionModel movement;
  final String? voicePath;

  @override
  List<Object?> get props => [movement, voicePath];
}

/// The user deleted a movement. It can be restored until the countdown ends.
final class MovementDeleteRequested extends MovementsEvent {
  const MovementDeleteRequested(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

/// Put the deleted movement back.
final class MovementUndoRequested extends MovementsEvent {
  const MovementUndoRequested(this.token);

  final int token;

  @override
  List<Object?> get props => [token];
}

/// The countdown finished, so the delete can no longer be undone.
final class MovementUndoExpired extends MovementsEvent {
  const MovementUndoExpired(this.token);

  final int token;

  @override
  List<Object?> get props => [token];
}
