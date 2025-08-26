abstract class NetworkConfigInterface {
  String get supabaseUrl;

  String get supabaseAnonKey;

  int get connectTimeout;

  int get receiveTimeout;

  bool get enableLogging;
}
