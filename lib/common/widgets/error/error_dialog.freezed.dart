// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_dialog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ErrorDialogArgs {
  String get description => throw _privateConstructorUsedError;
  void Function()? get onOk => throw _privateConstructorUsedError;
  String? get confirmText => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;

  /// Create a copy of ErrorDialogArgs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ErrorDialogArgsCopyWith<ErrorDialogArgs> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ErrorDialogArgsCopyWith<$Res> {
  factory $ErrorDialogArgsCopyWith(
          ErrorDialogArgs value, $Res Function(ErrorDialogArgs) then) =
      _$ErrorDialogArgsCopyWithImpl<$Res, ErrorDialogArgs>;
  @useResult
  $Res call(
      {String description,
      void Function()? onOk,
      String? confirmText,
      String? title});
}

/// @nodoc
class _$ErrorDialogArgsCopyWithImpl<$Res, $Val extends ErrorDialogArgs>
    implements $ErrorDialogArgsCopyWith<$Res> {
  _$ErrorDialogArgsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ErrorDialogArgs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? onOk = freezed,
    Object? confirmText = freezed,
    Object? title = freezed,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      onOk: freezed == onOk
          ? _value.onOk
          : onOk // ignore: cast_nullable_to_non_nullable
              as void Function()?,
      confirmText: freezed == confirmText
          ? _value.confirmText
          : confirmText // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ErrorDialogArgsImplCopyWith<$Res>
    implements $ErrorDialogArgsCopyWith<$Res> {
  factory _$$ErrorDialogArgsImplCopyWith(_$ErrorDialogArgsImpl value,
          $Res Function(_$ErrorDialogArgsImpl) then) =
      __$$ErrorDialogArgsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String description,
      void Function()? onOk,
      String? confirmText,
      String? title});
}

/// @nodoc
class __$$ErrorDialogArgsImplCopyWithImpl<$Res>
    extends _$ErrorDialogArgsCopyWithImpl<$Res, _$ErrorDialogArgsImpl>
    implements _$$ErrorDialogArgsImplCopyWith<$Res> {
  __$$ErrorDialogArgsImplCopyWithImpl(
      _$ErrorDialogArgsImpl _value, $Res Function(_$ErrorDialogArgsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ErrorDialogArgs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? onOk = freezed,
    Object? confirmText = freezed,
    Object? title = freezed,
  }) {
    return _then(_$ErrorDialogArgsImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      onOk: freezed == onOk
          ? _value.onOk
          : onOk // ignore: cast_nullable_to_non_nullable
              as void Function()?,
      confirmText: freezed == confirmText
          ? _value.confirmText
          : confirmText // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ErrorDialogArgsImpl implements _ErrorDialogArgs {
  const _$ErrorDialogArgsImpl(
      {required this.description, this.onOk, this.confirmText, this.title});

  @override
  final String description;
  @override
  final void Function()? onOk;
  @override
  final String? confirmText;
  @override
  final String? title;

  @override
  String toString() {
    return 'ErrorDialogArgs(description: $description, onOk: $onOk, confirmText: $confirmText, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorDialogArgsImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.onOk, onOk) || other.onOk == onOk) &&
            (identical(other.confirmText, confirmText) ||
                other.confirmText == confirmText) &&
            (identical(other.title, title) || other.title == title));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, description, onOk, confirmText, title);

  /// Create a copy of ErrorDialogArgs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorDialogArgsImplCopyWith<_$ErrorDialogArgsImpl> get copyWith =>
      __$$ErrorDialogArgsImplCopyWithImpl<_$ErrorDialogArgsImpl>(
          this, _$identity);
}

abstract class _ErrorDialogArgs implements ErrorDialogArgs {
  const factory _ErrorDialogArgs(
      {required final String description,
      final void Function()? onOk,
      final String? confirmText,
      final String? title}) = _$ErrorDialogArgsImpl;

  @override
  String get description;
  @override
  void Function()? get onOk;
  @override
  String? get confirmText;
  @override
  String? get title;

  /// Create a copy of ErrorDialogArgs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorDialogArgsImplCopyWith<_$ErrorDialogArgsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
