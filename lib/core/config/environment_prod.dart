import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:audingo/core/config/environment.dart';
import 'package:audingo/core/config/environment_config.dart';

class EnvironmentProd implements EnvironmentConfig {
  @override
  AppFlavor get environment => AppFlavor.prod;

  @override
  String get supabaseUrl =>
      dotenv.env['PROD_SUPABASE_URL'] ?? dotenv.env['SUPABASE_URL'] ?? '';

  @override
  int get connectTimeout => 30000;

  @override
  bool get enableLogging => false;

  @override
  int get receiveTimeout => 30000;

  @override
  String get supabaseAnonKey =>
      dotenv.env['PROD_SUPABASE_ANON_KEY'] ??
      dotenv.env['SUPABASE_ANON_KEY'] ??
      '';

  @override
  String get supabaseStorageUrl =>
      dotenv.env['PROD_SUPABASE_STORAGE_URL'] ??
      dotenv.env['SUPABASE_STORAGE_URL'] ??
      '${supabaseUrl}/storage/v1/object/public';

  @override
  String get appCastUrl =>
      dotenv.env['PROD_APPCAST_URL'] ??
      dotenv.env['APPCAST_URL'] ??
      '${supabaseUrl}/storage/v1/object/public/config/audingo-dev-appcast.xml';
}

