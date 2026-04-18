import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: routes,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final knownRoutes = routes.map((e) => e.path).toList();
      if (!knownRoutes.contains(state.matchedLocation)) {
        return AppRoutes.error404Screen;
      }
      return null;
    },
  );
}
