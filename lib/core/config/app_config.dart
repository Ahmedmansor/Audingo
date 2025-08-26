import 'package:audingo/core/config/environment.dart';
import 'package:audingo/core/config/environment_config.dart';

class AppConfig {
  final EnvironmentConfig config;

  AppConfig() : config = EnvironmentFactory.currentConfig;

  // Environment
  AppFlavor get environment => config.environment;

  bool get isDevelopment => environment.isDev;

  bool get isStaging => environment.isStage;

  bool get isProduction => environment.isProd;

  // Supabase configuration
  String get supabaseUrl => config.supabaseUrl;

  String get supabaseAnonKey => config.supabaseAnonKey;

  bool get enableLogging => config.enableLogging;

  // Network configuration
  int get connectTimeout => config.connectTimeout;

  int get receiveTimeout => config.receiveTimeout;

  String get appCastUrl => config.appCastUrl;
}
