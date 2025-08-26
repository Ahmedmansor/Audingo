// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filter_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FilterItemDto _$FilterItemDtoFromJson(Map<String, dynamic> json) {
  return _FilterItemDto.fromJson(json);
}

/// @nodoc
mixin _$FilterItemDto {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;

  /// Serializes this FilterItemDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FilterItemDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FilterItemDtoCopyWith<FilterItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilterItemDtoCopyWith<$Res> {
  factory $FilterItemDtoCopyWith(
          FilterItemDto value, $Res Function(FilterItemDto) then) =
      _$FilterItemDtoCopyWithImpl<$Res, FilterItemDto>;
  @useResult
  $Res call({int id, String name, String? icon});
}

/// @nodoc
class _$FilterItemDtoCopyWithImpl<$Res, $Val extends FilterItemDto>
    implements $FilterItemDtoCopyWith<$Res> {
  _$FilterItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FilterItemDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? icon = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FilterItemDtoImplCopyWith<$Res>
    implements $FilterItemDtoCopyWith<$Res> {
  factory _$$FilterItemDtoImplCopyWith(
          _$FilterItemDtoImpl value, $Res Function(_$FilterItemDtoImpl) then) =
      __$$FilterItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String? icon});
}

/// @nodoc
class __$$FilterItemDtoImplCopyWithImpl<$Res>
    extends _$FilterItemDtoCopyWithImpl<$Res, _$FilterItemDtoImpl>
    implements _$$FilterItemDtoImplCopyWith<$Res> {
  __$$FilterItemDtoImplCopyWithImpl(
      _$FilterItemDtoImpl _value, $Res Function(_$FilterItemDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of FilterItemDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? icon = freezed,
  }) {
    return _then(_$FilterItemDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FilterItemDtoImpl extends _FilterItemDto {
  const _$FilterItemDtoImpl({required this.id, required this.name, this.icon})
      : super._();

  factory _$FilterItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$FilterItemDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? icon;

  @override
  String toString() {
    return 'FilterItemDto(id: $id, name: $name, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterItemDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, icon);

  /// Create a copy of FilterItemDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterItemDtoImplCopyWith<_$FilterItemDtoImpl> get copyWith =>
      __$$FilterItemDtoImplCopyWithImpl<_$FilterItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FilterItemDtoImplToJson(
      this,
    );
  }
}

abstract class _FilterItemDto extends FilterItemDto {
  const factory _FilterItemDto(
      {required final int id,
      required final String name,
      final String? icon}) = _$FilterItemDtoImpl;
  const _FilterItemDto._() : super._();

  factory _FilterItemDto.fromJson(Map<String, dynamic> json) =
      _$FilterItemDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get icon;

  /// Create a copy of FilterItemDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterItemDtoImplCopyWith<_$FilterItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
