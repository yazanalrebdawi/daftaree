import 'package:go_router/go_router.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/features/auth/presentation/pages/login_page.dart';
import 'package:daftare/features/auth/presentation/pages/register_page.dart';

abstract final class AuthRoutes {
  static List<RouteBase> get routes => [
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: AppRoutes.register,
          builder: (context, state) => const RegisterPage(),
        ),
      ];
}
