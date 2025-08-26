import 'package:audingo/app/theme/theme.dart';
import 'package:flutter/material.dart';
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
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: ValueListenableBuilder<Locale>(
          valueListenable: Localization.locale,
          builder: (_, locale, __) {
            return MaterialApp.router(
              key: ValueKey(locale),
              routerConfig: AppRouter.router,
              restorationScopeId: restorationId,
              title: Localization.keys.appTitle,
              debugShowCheckedModeBanner: false,
              locale: locale,
              localizationsDelegates: Localization.delegates,
              supportedLocales: Localization.supportedLocales,
              localeListResolutionCallback: Localization.fall,
              theme: lightTheme(context),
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
