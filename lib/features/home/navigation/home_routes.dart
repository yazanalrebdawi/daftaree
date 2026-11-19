import 'package:go_router/go_router.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/features/home/presentation/pages/home_page.dart';

abstract final class HomeRoutes {
  static List<RouteBase> get routes => [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomePage(),
        ),
      ];
}
