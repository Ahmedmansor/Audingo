import 'package:flutter/cupertino.dart';
import 'package:audingo/core/typedefs/json.dart';

class DataProvider extends ChangeNotifier {
  DataProvider._();

  static final _instance = DataProvider._();

  factory DataProvider() => _instance;

  final JSON _store = {};

  T? getItem<T>([String? key]) => _store.containsKey(key ?? T.toString())
      ? _store[key ?? T.toString()]
      : null;

  /// add/update store item
  void setItem<T>(T item, [String? key, bool notify = false]) {
    _store[key ?? T.toString()] = item;

    if (notify) {
      notifyListeners();
    }
  }
}
