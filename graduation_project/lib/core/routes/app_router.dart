import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/features/static_screens/presentation/screens/error404_screen.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: routes,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      bool isLogedin =
          SharedPreferencesHelper.getString(LocalStorageVariables.token) !=
          null;
      if (!isLogedin) {
        return AppRoutes.loginScreen;
      }
      return null;
    },
    errorBuilder: (context, state) {
      return const Error404Screen();
    },
  );
}
