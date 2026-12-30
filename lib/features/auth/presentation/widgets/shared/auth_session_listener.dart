import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_event.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/auth/auth_enums.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_state.dart';

/// Stores a successful session, then the router leaves the auth screens.
class AuthSessionListener extends StatelessWidget {
  const AuthSessionListener({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) {
        final succeeded =
            current.success != null && current.success != previous.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage;
        return succeeded || failed;
      },
      listener: (context, state) {
        if (state.success == AuthSuccess.loggedIn ||
            state.success == AuthSuccess.registered) {
          final session = state.session;
          if (session != null) {
            context.read<AppManagerBloc>().add(AddAuthHeaderRequested(session));
          }
          return;
        }

        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;

        ToastificationUtil.error(message);
      },
      child: child,
    );
  }
}
