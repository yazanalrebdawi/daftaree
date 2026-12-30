import 'package:equatable/equatable.dart';
import 'package:daftare/features/home/helpers/movement_list_filter.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/transactions/params/transaction_write_params.dart';

sealed class MovementsEvent extends Equatable {
  const MovementsEvent();

  @override
  List<Object?> get props => [];
}

/// Load the first page of movements when the list has not been fetched yet.
final class MovementsRequested extends MovementsEvent {
  const MovementsRequested();
}

/// Reload the first page with the current filter.
final class MovementsRefreshed extends MovementsEvent {
  const MovementsRefreshed();
}

/// Retry after a failed first load.
final class MovementsRetryRequested extends MovementsEvent {
  const MovementsRetryRequested();
}

/// Load the next page of the current filter.
final class MovementsLoadMoreRequested extends MovementsEvent {
  const MovementsLoadMoreRequested();
}

/// Apply type, customer, and date filters from the server.
final class MovementsFilterChanged extends MovementsEvent {
  const MovementsFilterChanged(this.filter);

  final MovementListFilter filter;

  @override
  List<Object?> get props => [filter];
}

/// Load one movement for the details screen.
final class MovementDetailsRequested extends MovementsEvent {
  const MovementDetailsRequested(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

/// Load income and expense categories for the movement form.
final class MovementCategoriesRequested extends MovementsEvent {
  const MovementCategoriesRequested();
}

/// Parse the typed sentence. Nothing is saved.
final class MovementParseRequested extends MovementsEvent {
  const MovementParseRequested(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

/// Clear the last parse result after the form has applied it.
final class MovementParseConsumed extends MovementsEvent {
  const MovementParseConsumed();
}

/// Save a new movement.
final class MovementCreateRequested extends MovementsEvent {
  const MovementCreateRequested(this.params, {this.voicePath});

  final TransactionWriteParams params;
  final String? voicePath;

  @override
  List<Object?> get props => [params, voicePath];
}

/// Save an edited movement.
final class MovementUpdateRequested extends MovementsEvent {
  const MovementUpdateRequested({
    required this.id,
    required this.params,
    this.voicePath,
  });

  final int id;
  final TransactionWriteParams params;
  final String? voicePath;

  @override
  List<Object?> get props => [id, params, voicePath];
}

/// Hide a movement until undo ends, then delete it on the server.
final class MovementDeleteRequested extends MovementsEvent {
  const MovementDeleteRequested(this.movement);

  final TransactionModel movement;

  @override
  List<Object?> get props => [movement];
}

/// Put the deleted movement back before the server delete.
final class MovementUndoRequested extends MovementsEvent {
  const MovementUndoRequested(this.token);

  final int token;

  @override
  List<Object?> get props => [token];
}

/// The countdown finished, so the delete is sent to the server.
final class MovementUndoExpired extends MovementsEvent {
  const MovementUndoExpired(this.token);

  final int token;

  @override
  List<Object?> get props => [token];
}
