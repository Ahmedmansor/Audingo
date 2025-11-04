import 'package:audingo/modules/bottom_nav_bar/presentation/screens/layout_screen_view.dart';
import 'package:audingo/modules/listen/presentation/screens/listen_screen.dart';
import 'package:audingo/modules/quiz/presentation/screens/quiz_screen.dart';
import 'package:audingo/modules/settings/presentation/screens/settings_screen.dart';
import 'package:audingo/modules/splash/presentation/screens/splash_screen.dart';
import 'package:audingo/modules/words_translation/presentation/screens/words_translation_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
part 'routes.g.dart';

@TypedGoRoute<SplashRoute>(path: '/', name: 'splash_screen')
class SplashRoute extends GoRouteData {
  static const path = '/';

  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SplashScreen();
  }
}

@TypedGoRoute<LayoutRoute>(path: '/layout', name: 'layout_screen')
class LayoutRoute extends GoRouteData {
  static const String name = 'layout_screen';
  const LayoutRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LayoutScreenView();
}

@TypedGoRoute<WordsTranslationRoute>(
    path: '/words_translation', name: 'words_translation_screen')
class WordsTranslationRoute extends GoRouteData {
  final WordsTranslationArgs $extra;
  const WordsTranslationRoute({required this.$extra});

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      WordsTranslationScreen(
        args: $extra,
      );
} // create: (_) => getIt<WordsTranslationCubit>(),

@TypedGoRoute<QuizRoute>(path: '/quiz', name: 'quiz_screen')
class QuizRoute extends GoRouteData {
  const QuizRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => QuizScreen();
}

@TypedGoRoute<SettingsRoute>(path: '/settings', name: 'settings_screen')
class SettingsRoute extends GoRouteData {
  const SettingsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => SettingScreen();
}

@TypedGoRoute<ListenRoute>(path: '/listen', name: 'listen_screen')
class ListenRoute extends GoRouteData {
  final ListenArgs $extra;
  const ListenRoute({required this.$extra});

  @override
  Widget build(BuildContext context, GoRouterState state) => ListenScreen(
        args: $extra,
      );
}
