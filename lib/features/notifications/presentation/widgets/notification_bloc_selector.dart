import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:daftare/features/notifications/presentation/bloc/notification_state.dart';

/// Bell icon with the unread count. Reads the app-scoped [NotificationBloc].
class NotificationBlocSelector extends StatelessWidget {
  const NotificationBlocSelector({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<NotificationBloc, NotificationState, int>(
      selector: (state) => state.unreadCount,
      builder: (context, unreadCount) {
        return IconButton(
          onPressed: onPressed,
          icon: Badge(
            isLabelVisible: unreadCount > 0,
            label: Text('$unreadCount'),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.muted,
            ),
          ),
        );
      },
    );
  }
}
