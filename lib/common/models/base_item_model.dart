import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_item_model.freezed.dart';
part 'base_item_model.g.dart';

@freezed
class BaseItemModel with _$BaseItemModel {
  const factory BaseItemModel({
    required String id,
    required String name,
    String? icon,
  }) = _BaseItemModel;

  factory BaseItemModel.fromJson(Map<String, dynamic> json) =>
      _$BaseItemModelFromJson(json);
}
