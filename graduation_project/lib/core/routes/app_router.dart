import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/features/static_screens/presentation/screens/error404_screen.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    // initialLocation: AppRoutes.loginScreen,
    routes: routes,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) => const Error404Screen(),
  );
}
