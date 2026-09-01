import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:audingo/core/config/environment.dart';
import 'package:audingo/core/config/environment_config.dart';

class EnvironmentDev implements EnvironmentConfig {
  @override
  AppFlavor get environment => AppFlavor.dev;

  @override
  String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';

  @override
  int get connectTimeout => 30000;

  @override
  bool get enableLogging => true;

  @override
  int get receiveTimeout => 30000;

  @override
  String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  @override
  String get supabaseStorageUrl =>
      dotenv.env['SUPABASE_STORAGE_URL'] ??
      '${dotenv.env['SUPABASE_URL'] ?? ''}/storage/v1/object/public';

  @override
  String get appCastUrl =>
      dotenv.env['APPCAST_URL'] ??
      '${dotenv.env['SUPABASE_URL'] ?? ''}/storage/v1/object/public/config/audingo-dev-appcast.xml';
}

