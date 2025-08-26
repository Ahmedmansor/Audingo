import 'package:audingo/common/models/filter_item_model.dart';

/// defines how to select items in a filter
abstract class ItemSelectionStrategy<T extends FilterItemModel> {
  List<T> get selectedItems;

  void toggleItem(T item);

  bool isSelected(T item);

  void clear();
}

class MultipleSelectionStrategy<T extends FilterItemModel>
    implements ItemSelectionStrategy<T> {
  final List<T> _selectedItems;
  final int? maxSelections;

  MultipleSelectionStrategy({
    required List<T> selectedItems,
    List<T>? initialItems,
    this.maxSelections,
  }) : _selectedItems = initialItems != null ? List.from(initialItems) : [];

  @override
  void toggleItem(T item) {
    if (_selectedItems.contains(item)) {
      _selectedItems.remove(item);
    } else {
      if (maxSelections == null || _selectedItems.length < maxSelections!) {
        _selectedItems.add(item);
      }
    }
  }

  @override
  bool isSelected(T item) {
    return _selectedItems.contains(item);
  }

  @override
  void clear() => _selectedItems.clear();

  @override
  List<T> get selectedItems => [..._selectedItems];
}

class SingleSelectionStrategy<T extends FilterItemModel>
    implements ItemSelectionStrategy<T> {
  T? _selectedItem;

  SingleSelectionStrategy({required T? selectedItem})
      : _selectedItem = selectedItem;

  @override
  void toggleItem(T item) {
    _selectedItem = item;
  }

  @override
  bool isSelected(T item) {
    return _selectedItem == item;
  }

  @override
  void clear() => _selectedItem = null;

  @override
  List<T> get selectedItems => _selectedItem == null ? [] : [_selectedItem!];
}
