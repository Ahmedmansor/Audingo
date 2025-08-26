import 'package:injectable/injectable.dart';
import 'package:audingo/common/models/filter_item_dto.dart';
import 'package:audingo/common/models/filter_item_model.dart';

abstract class FilterItemMapper {
  FilterItemModel toEntity(FilterItemDto dto);

  FilterItemDto toDto(FilterItemModel entity);
}

@Singleton(as: FilterItemMapper)
class FilterItemMapperImpl implements FilterItemMapper {
  @override
  FilterItemModel toEntity(FilterItemDto dto) {
    return FilterItemModel(
      id: dto.id,
      name: dto.name,
      icon: dto.icon,
    );
  }

  @override
  FilterItemDto toDto(FilterItemModel entity) {
    return FilterItemDto(
      id: entity.id,
      name: entity.name,
      icon: entity.icon,
    );
  }
}
