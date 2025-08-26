import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

/// LEGACY .. Migrate to new SharedPreferences

/// AppPrefs is injected to be initialized, as the class itself is a singleton
@singleton
class AppPrefs {
  static late final SharedPreferences _prefs;

  static final _instance = AppPrefs._internal();

  AppPrefs._internal() {
    SharedPreferences.getInstance().then((value) => _prefs = value);
  }

  factory AppPrefs() => _instance;

  String? getStringVal(String key) {
    if (_prefs.containsKey(key)) {
      String? stringValue = _prefs.getString(key);

      return stringValue;
    } else {
      return null;
    }
  }

  Map<String, dynamic>? getJsonAsMap(String key) {
    if (_prefs.containsKey(key)) {
      Map<String, dynamic>? stringValue =
          const JsonDecoder().convert(_prefs.getString(key) ?? '');
      return stringValue;
    } else {
      return null;
    }
  }

  setMapAsJson(String key, dynamic val) {
    _prefs.setString(key, json.encode(val));
  }

  int getIntVal(String key) {
    int intValue = _prefs.get(key) as int? ?? 0;

    return intValue;
  }

  setStringVal(String key, String val) {
    _prefs.setString(key, val);
  }

  setIntVal(String key, int val) {
    _prefs.setInt(key, val);
  }

  deleteKey(String key) {
    _prefs.remove(key);
  }

  bool isAvailable(String key) {
    bool available = _prefs.containsKey(key);

    return available;
  }

  setBooleanVal(String key, bool val) {
    _prefs.setBool(key, val);
  }

  bool? getBooleanVal(String key) {
    bool? booleanValue = _prefs.getBool(key);

    return booleanValue;
  }

  List<String>? getStringList(String key) {
    if (_prefs.containsKey(key)) {
      List<String>? stringValue = _prefs.getStringList(key);

      return stringValue;
    } else {
      return null;
    }
  }

  setStringList(String key, List<String> val) {
    _prefs.setStringList(key, val);
  }
}
