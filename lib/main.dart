import 'package:audingo/core/di/di.dart';
import 'package:audingo/core/feature/notification_service.dart';
import 'package:audingo/localization/localization.dart';

import 'package:device_preview/device_preview.dart';
import 'package:fimber/fimber.dart';
import 'package:firebase_core/firebase_core.dart';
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

    // Initialize Firebase for Android and iOS
    await Firebase.initializeApp();

    // Initialize dependencies first
    await configureDependencies();

    // Initialize Notification Service for study reminders
    await getIt<NotificationService>().initialize();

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
