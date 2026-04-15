import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    // initialLocation: AppRoutes.loginScreen,
    routes: routes,
    debugLogDiagnostics: true,
  );
}
