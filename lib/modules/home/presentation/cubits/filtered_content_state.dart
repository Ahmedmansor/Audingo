import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

part 'filtered_content_state.freezed.dart';

@freezed
class FilteredContentState with _$FilteredContentState {
  const factory FilteredContentState.initial() = _Initial;
  const factory FilteredContentState.loading() = _Loading;
  const factory FilteredContentState.loaded({
    required List<EducationItem> educationItems,
  }) = _Loaded;
  const factory FilteredContentState.error({
    required String message,
  }) = _Error;
}
