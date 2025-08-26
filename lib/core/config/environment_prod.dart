import 'package:audingo/core/config/environment.dart';
import 'package:audingo/core/config/environment_config.dart';

class EnvironmentProd implements EnvironmentConfig {
  @override
  AppFlavor get environment => AppFlavor.prod;

  @override
  // String get supabaseUrl => 'https://iwlhitpqxdofhsogfkdi.supabase.co';
  String get supabaseUrl => 'https://slrtyurekphkxavbcecu.supabase.co';

  @override
  int get connectTimeout => 30000;

  @override
  bool get enableLogging => false;

  @override
  int get receiveTimeout => 30000;

  @override
  // String get supabaseAnonKey =>
  //     'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Iml3bGhpdHBxeGRvZmhzb2dma2RpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQyNDMwNjMsImV4cCI6MjA2OTgxOTA2M30.MhtJWe0ahMEOt7Hk2G4-ZQQi7_YUrrswAqslAzMj_HI';
  String get supabaseAnonKey =>
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNscnR5dXJla3Boa3hhdmJjZWN1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTUxMDEyMjMsImV4cCI6MjA3MDY3NzIyM30.26mz1kNAdEfbvXZgdhnicQTIVDnvsUPd6Bbz3C_lrxo';

  // String get supabaseStorageUrl =>
  //     'https://iwlhitpqxdofhsogfkdi.supabase.co/storage/v1/object/public';
  @override
  String get supabaseStorageUrl =>
      'https://slrtyurekphkxavbcecu.supabase.co/storage/v1/object/public';

  @override
  String get appCastUrl =>
      'https://slrtyurekphkxavbcecu.supabase.co/storage/v1/object/public/config//audingo-dev-appcast.xml';
}
