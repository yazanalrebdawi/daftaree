import 'package:flutter_bloc/flutter_bloc.dart';

void safeEmit<S>(Emitter<S> emit, S newState) {
  if (emit.isDone) return;
  emit(newState);
}
