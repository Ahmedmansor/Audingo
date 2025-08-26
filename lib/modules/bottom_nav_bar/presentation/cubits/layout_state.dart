import 'package:freezed_annotation/freezed_annotation.dart';

part 'layout_state.freezed.dart';

@freezed
class LayoutState with _$LayoutState {
  const factory LayoutState({
    required int selectedIndex,
  }) = _LayoutState;
}
