// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FilterItemDtoImpl _$$FilterItemDtoImplFromJson(Map<String, dynamic> json) =>
    _$FilterItemDtoImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$$FilterItemDtoImplToJson(_$FilterItemDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
    };
