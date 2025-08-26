import 'package:audingo/resources/keys_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:audingo/app/navigation/routes.dart' as internal_routes;

class AppRouter {
  const AppRouter._();

  static const initialLocation = internal_routes.SplashRoute.path;

  static final _routes = [
    ...internal_routes.$appRoutes,
  ];

  static final GoRouter router = GoRouter(
      navigatorKey: KeysManager.navigatorKey,
      initialLocation: initialLocation,
      routes: _routes,
      observers: [
        KeysManager.routeObserver,
      ]);
}
