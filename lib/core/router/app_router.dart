import 'package:go_router/go_router.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/features/auth/navigation/auth_routes.dart';
import 'package:daftare/features/home/navigation/home_routes.dart';

abstract final class AppRouter {
  static GoRouter create() {
    return GoRouter(
      initialLocation: AppRoutes.login,
      routes: [
        ...AuthRoutes.routes,
        ...HomeRoutes.routes,
      ],
    );
  }
}
