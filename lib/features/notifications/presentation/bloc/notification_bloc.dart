import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/features/notifications/presentation/bloc/notification_event.dart';
import 'package:daftare/features/notifications/presentation/bloc/notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc() : super(const NotificationState()) {
    on<NotificationReceived>(_onReceived);
    on<NotificationMarkedRead>(_onMarkedRead);
  }

  void _onReceived(
    NotificationReceived event,
    Emitter<NotificationState> emit,
  ) {
    final alreadyReceived =
        state.notifications.any((n) => n.id == event.notification.id);
    if (alreadyReceived) return;

    emit(NotificationState(
      notifications: [event.notification, ...state.notifications],
    ));
  }

  void _onMarkedRead(
    NotificationMarkedRead event,
    Emitter<NotificationState> emit,
  ) {
    emit(NotificationState(
      notifications: [
        for (final n in state.notifications)
          n.id == event.id ? n.markedAsRead() : n,
      ],
    ));
  }
}
