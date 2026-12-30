import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_bloc.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_bloc.dart';

/// Provides one [AuthBloc] for the login and register routes.
class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: di<AppManagerBloc>()),
        BlocProvider(create: (_) => di<AuthBloc>()),
      ],
      child: child,
    );
  }
}
