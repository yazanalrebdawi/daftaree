import 'package:equatable/equatable.dart';
import 'package:daftare/features/notifications/data/models/app_notification.dart';

sealed class NotificationEvent extends Equatable {
  const NotificationEvent();
}

final class NotificationReceived extends NotificationEvent {
  const NotificationReceived(this.notification);

  final AppNotification notification;

  @override
  List<Object?> get props => [notification];
}

final class NotificationMarkedRead extends NotificationEvent {
  const NotificationMarkedRead(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
