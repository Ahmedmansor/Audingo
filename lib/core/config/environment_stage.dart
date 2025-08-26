import 'package:audingo/core/config/environment.dart';
import 'package:audingo/core/config/environment_config.dart';

class EnvironmentStage implements EnvironmentConfig {
  @override
  AppFlavor get environment => AppFlavor.stage;

  @override
  String get supabaseUrl => 'https://zynlqjygapwmgcashvso.supabase.co';

  @override
  int get connectTimeout => 30000;

  @override
  bool get enableLogging => true;

  @override
  int get receiveTimeout => 30000;

  @override
  String get supabaseAnonKey => 'your-stage-anon-key';

  @override
  String get supabaseStorageUrl =>
      'https://zynlqjygapwmgcashvso.supabase.co/storage/v1/object/public';

  @override
  String get appCastUrl => 'https://appcast.audingo.com';
}
