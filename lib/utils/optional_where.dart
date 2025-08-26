T? optionalWhere<T>({
  required List<dynamic> list,
  required bool Function(T) wherePredicate,
}) {
  List<T> typeFilteredList = list.whereType<T>().toList();
  try {
    return typeFilteredList.firstWhere(wherePredicate);
  } catch (_) {
    return null;
  }
}
