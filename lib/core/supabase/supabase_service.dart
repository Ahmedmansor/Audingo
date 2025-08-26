import 'package:fimber/fimber.dart';
import 'package:audingo/core/config/app_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static SupabaseService? _instance;
  static const _maxRetries = 2;
  static const _retryDelay = Duration(seconds: 1);

  final AppConfig _config;
  late final SupabaseClient _client;
  bool _isInitialized = false;

  SupabaseService._internal(this._config);

  factory SupabaseService(AppConfig config) {
    _instance ??= SupabaseService._internal(config);
    return _instance!;
  }

  static SupabaseService get instance {
    if (_instance == null) {
      throw StateError(
          'SupabaseService not initialized. Create an instance with AppConfig first.');
    }
    return _instance!;
  }

  SupabaseClient get client {
    if (!_isInitialized) {
      throw StateError('Supabase is not initialized. Call initialize() first.');
    }
    return _client;
  }

  Future<bool> initialize() async {
    if (_isInitialized) {
      return true;
    }

    int retryCount = 0;
    while (retryCount < _maxRetries) {
      try {
        await Supabase.initialize(
          url: _config.supabaseUrl,
          anonKey: _config.supabaseAnonKey,
          debug: _config.enableLogging,
          storageOptions: const StorageClientOptions(
            retryAttempts: _maxRetries,
          ),
        );

        // Verify initialization
        _client = Supabase.instance.client;
        _isInitialized = true;

        if (_client.auth.currentSession == null) {
          Fimber.d('Supabase initialized successfully (no active session)');
        } else {
          Fimber.d('Supabase initialized successfully (active session found)');
        }

        return true;
      } catch (e, stackTrace) {
        retryCount++;
        Fimber.e(
          'Failed to initialize Supabase (attempt $retryCount/$_maxRetries)',
          ex: e,
          stacktrace: stackTrace,
        );

        if (retryCount == _maxRetries) {
          _isInitialized = false;
          return false;
        }

        await Future.delayed(_retryDelay * retryCount);
      }
    }

    return false;
  }

  bool get isInitialized => _isInitialized;
}
