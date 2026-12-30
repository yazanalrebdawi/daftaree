import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/app_manager/app_manager_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_state.dart';
import 'package:daftare/core/router/go_router_refresh_stream.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/features/auth/navigation/auth_routes.dart';
import 'package:daftare/features/home/navigation/home_routes.dart';

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');

  /// Exact or path-segment prefix match, so `/login-help` doesn't match `/login`.
  static bool _matchesPrefix(String location, String prefix) =>
      location == prefix || location.startsWith('$prefix/');

  static bool _isAuth(String location) =>
      _matchesPrefix(location, AppRoutes.login) ||
      _matchesPrefix(location, AppRoutes.register);

  /// Where [redirect] sends [location] for [state]. Null means stay.
  static String? redirectFor(AppManagerState state, String location) {
    if (state is AppManagerInitial) {
      return _isAuth(location) ? null : AppRoutes.login;
    }

    if (!state.isLoggedIn) {
      return _isAuth(location) ? null : AppRoutes.login;
    }

    if (_isAuth(location)) {
      return AppRoutes.home;
    }

    return null;
  }

  /// Single rule for "where does this session land".
  static String landingFor(AppManagerState state) {
    return state.isLoggedIn ? AppRoutes.home : AppRoutes.login;
  }

  static GoRouter create(AppManagerBloc appManager) {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: AppRoutes.login,
      refreshListenable: GoRouterRefreshStream(appManager.stream),
      redirect: (BuildContext context, GoRouterState state) {
        return redirectFor(appManager.state, state.matchedLocation);
      },
      routes: [
        ...AuthRoutes.routes,
        ...HomeRoutes.routes,
      ],
    );
  }
}
