import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';

const int movementUndoSeconds = 5;

/// Shows the undo snackbar for the route that is currently visible.
class MovementUndoListener extends StatelessWidget {
  const MovementUndoListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<MovementsBloc, MovementsState>(
      listenWhen: (previous, current) =>
          previous.undo?.token != current.undo?.token,
      listener: (context, state) {
        final undo = state.undo;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;
          if (ModalRoute.of(context)?.isCurrent != true) return;
          final messenger = ScaffoldMessenger.of(context);
          messenger.hideCurrentSnackBar();
          if (undo == null) return;
          messenger
              .showSnackBar(
                SnackBar(
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppColors.ink,
                  duration: const Duration(seconds: movementUndoSeconds),
                  content: const MovementUndoCountdown(
                    seconds: movementUndoSeconds,
                  ),
                  action: SnackBarAction(
                    label: AppStrings.movementUndo,
                    textColor: AppColors.surface,
                    onPressed: () {
                      context
                          .read<MovementsBloc>()
                          .add(MovementUndoRequested(undo.token));
                    },
                  ),
                ),
              )
              .closed
              .then((reason) {
            if (reason == SnackBarClosedReason.action) return;
            if (!context.mounted) return;
            context
                .read<MovementsBloc>()
                .add(MovementUndoExpired(undo.token));
          });
        });
      },
      child: child,
    );
  }
}

class MovementUndoCountdown extends StatefulWidget {
  const MovementUndoCountdown({required this.seconds, super.key});

  final int seconds;

  @override
  State<MovementUndoCountdown> createState() => _MovementUndoCountdownState();
}

class _MovementUndoCountdownState extends State<MovementUndoCountdown> {
  late int _remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remaining = widget.seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_remaining <= 1) {
        timer.cancel();
        return;
      }
      setState(() => _remaining -= 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '${AppStrings.movementDeleted}  $_remaining',
      style: UI.typography.bodyMedium.copyWith(color: AppColors.surface),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
