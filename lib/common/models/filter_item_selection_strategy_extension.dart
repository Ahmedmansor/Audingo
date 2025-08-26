import 'package:audingo/common/models/filter_item_model.dart';

import 'filter_item_selection_strategy.dart';

extension FilterItemSelectionStrategy<T extends FilterItemModel>
    on FilterModel<T> {
  ItemSelectionStrategy<T> get selectionStrategy {
    if (this is MultipleChoiceFilterModel) {
      final multipleChoiceFilterModel = this as MultipleChoiceFilterModel<T>;
      return MultipleSelectionStrategy<T>(
        selectedItems: multipleChoiceFilterModel.appliedItems,
        initialItems: multipleChoiceFilterModel.appliedItems,
        maxSelections: multipleChoiceFilterModel.maxSelections,
      );
    } else {
      final singleChoiceFilterModel = this as SingleChoiceFilterModel<T>;
      return SingleSelectionStrategy<T>(
        selectedItem: singleChoiceFilterModel.appliedItems.isNotEmpty
            ? singleChoiceFilterModel.appliedItems.first
            : null,
      );
    }
  }
}
