class FilterItemModel {
  final int id;
  final String name;
  final String? icon;

  const FilterItemModel({
    required this.id,
    required this.name,
    this.icon,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is FilterItemModel && other.id == id && other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ icon.hashCode;
}

abstract class FilterModel<T extends FilterItemModel> {
  final List<T> items;
  final String id;
  final String title;
  final String fullTitle;
  final String subtitle;
  final bool enableSearch;
  final bool isMultipleSelection;
  final bool showClearAll;
  final int? maxSelections;

  List<T> get appliedItems;

  set appliedItems(List<T> items);

  bool get isActive;

  String get activeTitle;

  FilterModel({
    required this.items,
    required this.title,
    required this.fullTitle,
    required this.id,
    required this.subtitle,
    required this.enableSearch,
    required this.isMultipleSelection,
    this.maxSelections,
    this.showClearAll = true,
  });

  factory FilterModel.create({
    required List<T> items,
    required String title,
    required String fullTitle,
    required String id,
    required String subtitle,
    required bool enableSearch,
    int? maxSelections,
    bool showClearAll = true,
  }) {
    if (maxSelections == 1) {
      return SingleChoiceFilterModel<T>(
        items: items,
        title: title,
        fullTitle: fullTitle,
        id: id,
        subtitle: subtitle,
        enableSearch: enableSearch,
        showClearAll: showClearAll,
      );
    } else {
      return MultipleChoiceFilterModel<T>(
        items: items,
        title: title,
        fullTitle: fullTitle,
        id: id,
        subtitle: subtitle,
        enableSearch: enableSearch,
        maxSelections: maxSelections,
        showClearAll: showClearAll,
      );
    }
  }
}

class MultipleChoiceFilterModel<T extends FilterItemModel>
    extends FilterModel<T> {
  final List<T> _appliedItems;

  MultipleChoiceFilterModel({
    List<T> appliedItems = const [],
    required super.items,
    required super.title,
    required super.fullTitle,
    required super.id,
    required super.subtitle,
    required super.enableSearch,
    super.maxSelections,
    super.showClearAll,
  })  : _appliedItems = List<T>.from(appliedItems),
        super(isMultipleSelection: true);

  @override
  String get activeTitle {
    return _appliedItems.map((item) => item.name).join(', ');
  }

  @override
  bool get isActive => _appliedItems.isNotEmpty;

  @override
  List<T> get appliedItems => [..._appliedItems];

  @override
  set appliedItems(List<T> items) {
    _appliedItems.clear();
    if (maxSelections != null) {
      _appliedItems.addAll(items.take(maxSelections!));
    } else {
      _appliedItems.addAll(items);
    }
  }
}

class SingleChoiceFilterModel<T extends FilterItemModel>
    extends FilterModel<T> {
  T? _appliedItem;

  SingleChoiceFilterModel({
    required super.items,
    required super.title,
    required super.fullTitle,
    required super.id,
    required super.subtitle,
    required super.enableSearch,
      T? appliedItem,
      super.showClearAll})  : _appliedItem = appliedItem,
        super(isMultipleSelection: false, maxSelections: 1);

  @override
  String get activeTitle {
    return _appliedItem == null
        ? title
        : items.firstWhere((e) => e == _appliedItem).name;
  }

  @override
  bool get isActive => _appliedItem != null;

  @override
  set appliedItems(List<T> items) {
    _appliedItem = items.isNotEmpty ? items.first : null;
  }

  @override
  List<T> get appliedItems =>
      _appliedItem == null ? List.empty() : List.from([_appliedItem!]);
}
