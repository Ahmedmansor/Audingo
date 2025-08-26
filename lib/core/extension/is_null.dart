extension NullBool on Object? {
  bool get isNull => this == null;

  bool get isNotNull => this != null;
}

extension EmptyIterable on Iterable? {
  bool get isEmpty => isNull || this!.isEmpty;
}

extension EmptyMap on Map? {
  bool get isEmpty => isNull || this!.isEmpty;
}
