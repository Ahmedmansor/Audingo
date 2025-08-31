import 'package:audingo/core/di/di.dart';
import 'package:audingo/localization/localization.dart';
import 'package:device_preview/device_preview.dart';
import 'package:fimber/fimber.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';
import 'my_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _initializeApp();
}

Future<void> _initializeApp() async {
  try {
    // Initialize Fimber for logging
    Fimber.plantTree(DebugTree());

    // Initialize dependencies first
    await configureDependencies();

    await Future.wait<dynamic>([
      Localization.ensureInitialized(),
    ]);

    runApp(
      DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) => ShowCaseWidget(
          builder: (context) => const MyApp(),
        ),
      ),
    );
  } catch (e, stackTrace) {
    Fimber.e('Failed to initialize app', ex: e, stacktrace: stackTrace);
    rethrow;
  }
}
