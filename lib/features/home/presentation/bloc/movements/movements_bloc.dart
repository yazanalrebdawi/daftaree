import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';

/// Owns the movements shown on home for this session.
class MovementsBloc extends Bloc<MovementsEvent, MovementsState> {
  MovementsBloc() : super(const MovementsState()) {
    on<MovementSaveRequested>(_onSaveRequested);
    on<MovementDeleteRequested>(_onDeleteRequested);
    on<MovementUndoRequested>(_onUndoRequested);
    on<MovementUndoExpired>(_onUndoExpired);
  }

  void _onSaveRequested(
    MovementSaveRequested event,
    Emitter<MovementsState> emit,
  ) {
    final movements = List<Movement>.of(state.movements);
    final index = movements.indexWhere((item) => item.id == event.movement.id);
    if (index >= 0) {
      movements[index] = event.movement;
    } else {
      movements.insert(0, event.movement);
    }
    emit(
      MovementsState(
        movements: movements,
        undoToken: state.undoToken,
      ),
    );
  }

  void _onDeleteRequested(
    MovementDeleteRequested event,
    Emitter<MovementsState> emit,
  ) {
    final index = state.movements.indexWhere((item) => item.id == event.id);
    if (index < 0) return;
    final removed = state.movements[index];
    final token = state.undoToken + 1;
    emit(
      MovementsState(
        movements: [
          for (final movement in state.movements)
            if (movement.id != event.id) movement,
        ],
        undo: MovementUndo(movement: removed, index: index, token: token),
        undoToken: token,
      ),
    );
  }

  void _onUndoRequested(
    MovementUndoRequested event,
    Emitter<MovementsState> emit,
  ) {
    final undo = state.undo;
    if (undo == null || undo.token != event.token) return;
    final movements = List<Movement>.of(state.movements);
    final index = undo.index.clamp(0, movements.length);
    movements.insert(index, undo.movement);
    emit(
      MovementsState(
        movements: movements,
        undoToken: state.undoToken,
      ),
    );
  }

  void _onUndoExpired(
    MovementUndoExpired event,
    Emitter<MovementsState> emit,
  ) {
    if (state.undo?.token != event.token) return;
    emit(
      MovementsState(
        movements: state.movements,
        undoToken: state.undoToken,
      ),
    );
  }
}
