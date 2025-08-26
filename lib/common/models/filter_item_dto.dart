import 'package:freezed_annotation/freezed_annotation.dart';

part 'filter_item_dto.freezed.dart';
part 'filter_item_dto.g.dart';

@freezed
class FilterItemDto with _$FilterItemDto {
  const factory FilterItemDto({
    required int id,
    required String name,
    String? icon,
  }) = _FilterItemDto;

  const FilterItemDto._();

  factory FilterItemDto.fromJson(Map<String, dynamic> json) =>
      _$FilterItemDtoFromJson(json);
}
