import 'package:audingo/core/di/di.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/screens/layout_screen_view.dart';
import 'package:audingo/modules/home/presentation/cubits/filtered_content_cubit.dart';
import 'package:audingo/modules/home/presentation/screens/filtered_content_screen.dart';
import 'package:audingo/modules/home/presentation/screens/level_selection_screen.dart';
import 'package:audingo/modules/home/presentation/screens/see_all_songs_screen.dart';
import 'package:audingo/modules/listen/presentation/screens/listen_screen.dart';
import 'package:audingo/modules/quiz/presentation/screens/quiz_screen.dart';
import 'package:audingo/modules/settings/presentation/screens/settings_screen.dart';
import 'package:audingo/modules/splash/presentation/screens/splash_screen.dart';
import 'package:audingo/modules/words_translation/presentation/screens/words_translation_screen.dart';
import 'package:audingo/modules/aj_hoge/presentation/screens/aj_episodes_screen.dart';
import 'package:audingo/modules/aj_hoge/presentation/screens/aj_episode_stream_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  final QuizArgs? $extra;
  const QuizRoute({this.$extra});

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      QuizScreen(args: $extra);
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

@TypedGoRoute<LevelSelectionRoute>(
    path: '/level_selection', name: 'level_selection_screen')
class LevelSelectionRoute extends GoRouteData {
  final String category;
  const LevelSelectionRoute({required this.category});

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      LevelSelectionScreen(category: category);
}

@TypedGoRoute<FilteredContentRoute>(
    path: '/filtered_content', name: 'filtered_content_screen')
class FilteredContentRoute extends GoRouteData {
  final String category;
  final String levelTag;
  const FilteredContentRoute({
    required this.category,
    required this.levelTag,
  });

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => getIt<FilteredContentCubit>(),
      child: FilteredContentScreen(
        category: category,
        levelTag: levelTag,
      ),
    );
  }
}

@TypedGoRoute<SeeAllSongsRoute>(
    path: '/see_all_songs', name: 'see_all_songs_screen')
class SeeAllSongsRoute extends GoRouteData {
  final SeeAllSongsArgs $extra;
  const SeeAllSongsRoute({required this.$extra});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SeeAllSongsScreen(educationItems: $extra.educationItems);
  }
}

@TypedGoRoute<AjEpisodesRoute>(path: '/aj_episodes', name: 'aj_episodes_screen')
class AjEpisodesRoute extends GoRouteData {
  const AjEpisodesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AjEpisodesScreen();
  }
}

@TypedGoRoute<AjEpisodeStreamRoute>(
    path: '/aj_episode_stream', name: 'aj_episode_stream_screen')
class AjEpisodeStreamRoute extends GoRouteData {
  final AjEpisodeStreamArgs $extra;
  const AjEpisodeStreamRoute({required this.$extra});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return AjEpisodeStreamScreen(args: $extra);
  }
}

/// Arguments class for SeeAllSongsRoute
