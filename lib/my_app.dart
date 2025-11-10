import 'package:audingo/app/theme/theme.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_cubit.dart';
import 'package:audingo/modules/theme/presentation/cubit/theme_state.dart';
import 'package:audingo/modules/listen/presentation/widgets/connectivity_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import 'app/navigation/app_router.dart';
import 'app/providers.dart';
import 'localization/localization.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with RestorationMixin {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: ValueListenableBuilder<Locale>(
          valueListenable: Localization.locale,
          builder: (_, locale, __) {
            return BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, themeState) {
                return MaterialApp.router(
                  key: ValueKey('$locale'),
                  routerConfig: AppRouter.router,
                  restorationScopeId: restorationId,
                  title: Localization.keys.appTitle,
                  debugShowCheckedModeBanner: false,
                  locale: locale,
                  localizationsDelegates: Localization.delegates,
                  supportedLocales: Localization.supportedLocales,
                  localeListResolutionCallback: Localization.fall,
                  theme: lightTheme(context),
                  darkTheme: darkTheme(context),
                  themeMode:
                      themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                  builder: (context, child) {
                    // Wrap the entire app with global connectivity banner
                    return GlobalConnectivityBanner(
                      child: child ?? const SizedBox.shrink(),
                    );
                  },
                );
              },
            );
          }),
    );
  }

  final RestorableInt _counter = RestorableInt(0);

  @override
  String? get restorationId => 'counterWidget';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_counter, 'counter');
  }
}
