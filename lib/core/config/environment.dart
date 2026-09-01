import 'package:fimber/fimber.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:audingo/core/config/environment_config.dart';
import 'package:audingo/core/config/environment_dev.dart';
import 'package:audingo/core/config/environment_prod.dart';
import 'package:audingo/core/config/environment_stage.dart';

enum AppFlavor {
  dev,
  stage,
  prod;

  bool get isDev => this == AppFlavor.dev;

  bool get isStage => this == AppFlavor.stage;

  bool get isProd => this == AppFlavor.prod;

  String get name {
    switch (this) {
      case AppFlavor.dev:
        return 'dev';
      case AppFlavor.stage:
        return 'stage';
      case AppFlavor.prod:
        return 'prod';
    }
  }

  static AppFlavor fromString(String value) {
    switch (value.toLowerCase()) {
      case 'stage':
        return AppFlavor.stage;
      case 'prod':
        return AppFlavor.prod;
      case 'dev':
      default:
        return AppFlavor.dev;
    }
  }
}

class EnvironmentFactory {
  static EnvironmentConfig? _instance;

  static EnvironmentConfig get currentConfig => _instance!;

  static const _methodChannel = 'app.channel.shared.data';

  static Future<void> initialize() async {
    if (_instance != null) return;

    try {
      await dotenv.load(fileName: ".env");
    } catch (e) {
      Fimber.w('Could not load .env file: $e');
    }

    String flavor;
    try {
      // Try to get flavor from platform channel
      const platform = MethodChannel(_methodChannel);
      flavor = await platform.invokeMethod('getFlavor') ?? 'dev';

      Fimber.i('Flavor from platform: $flavor');
    } catch (e) {
      // Fallback to dev in case of error
      if (kDebugMode) {
        print('Error getting flavor from platform: $e');
      }
      flavor = 'dev';
    }

    final appFlavor = AppFlavor.fromString(flavor);

    switch (appFlavor) {
      case AppFlavor.stage:
        _instance = EnvironmentStage();
      case AppFlavor.prod:
        _instance = EnvironmentProd();
      case AppFlavor.dev:
        _instance = EnvironmentDev();
    }

    if (kDebugMode) {
      print('Environment: ${_instance!.environment.name}');
      print('Supabase URL: ${_instance!.supabaseUrl}');
      print('Logging enabled: ${_instance!.enableLogging}');
    }
  }
}
