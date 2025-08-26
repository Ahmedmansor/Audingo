import 'package:audingo/core/config/environment.dart';

abstract class EnvironmentConfig {
  AppFlavor get environment;
  String get supabaseUrl;
  String get supabaseStorageUrl;
  String get supabaseAnonKey;
  bool get enableLogging;
  int get connectTimeout;
  int get receiveTimeout;
  String get appCastUrl;
}
