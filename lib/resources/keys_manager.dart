import 'package:flutter/widgets.dart';
import 'package:one_context/one_context.dart';

abstract class KeysManager {
  static final RouteObserver<ModalRoute<void>> routeObserver =
      RouteObserver<ModalRoute<void>>();

  static final GlobalKey<NavigatorState> navigatorKey = OneContext().key;

  static BuildContext? context() => null;

  /// Providing a restorationScopeId allows the Navigator built by the
  /// MaterialApp to restore the navigation stack when a user leaves and
  /// returns to the app after it has been killed while running in the
  /// background.
  static const restorationScopeId = 'app';
}
