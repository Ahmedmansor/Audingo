import 'package:injectable/injectable.dart';
import 'package:audingo/core/config/app_config.dart';
import 'package:audingo/core/network/config/network_config.dart';
import 'package:audingo/core/network/config/network_config_interface.dart';
import 'package:audingo/core/supabase/supabase_service.dart';
import 'package:audingo/core/tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @singleton
  AppConfig get appConfig => AppConfig();

  @singleton
  NetworkConfigInterface get networkConfig => NetworkConfig(appConfig);

  @singleton
  SupabaseService get supabaseService => SupabaseService(appConfig);

  @lazySingleton
  SupabaseClient get supabaseClient => supabaseService.client;

  @singleton
  Supabase get supabase => Supabase.instance;

  @preResolve
  Future<TtsService> get ttsService async {
    await TtsService.initialize();
    return TtsService.instance;
  }
}
