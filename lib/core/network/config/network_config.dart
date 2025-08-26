import 'package:injectable/injectable.dart';
import 'package:audingo/core/config/app_config.dart';

import 'network_config_interface.dart';

@singleton
class NetworkConfig implements NetworkConfigInterface {
  final AppConfig _appConfig;

  NetworkConfig(this._appConfig);

  @override
  String get supabaseUrl => _appConfig.supabaseUrl;

  @override
  String get supabaseAnonKey => _appConfig.supabaseAnonKey;

  @override
  int get connectTimeout => _appConfig.connectTimeout;

  @override
  int get receiveTimeout => _appConfig.receiveTimeout;

  @override
  bool get enableLogging => _appConfig.enableLogging;
}
