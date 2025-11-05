import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.loading() = _Loading;
  const factory HomeState.loaded({
    required List<EducationItem> educationItems,
  }) = _Loaded;
  const factory HomeState.error({
    required String message,
  }) = _Error;
}

