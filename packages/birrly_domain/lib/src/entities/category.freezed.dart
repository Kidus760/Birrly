// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryMeta {

 String get key; String get label; String get color;
/// Create a copy of CategoryMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryMetaCopyWith<CategoryMeta> get copyWith => _$CategoryMetaCopyWithImpl<CategoryMeta>(this as CategoryMeta, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryMeta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMeta&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.color, _this.color) || other.color == _this.color));
}


@override
int get hashCode {
  final _this = this as CategoryMeta;
  return Object.hash(runtimeType,_this.key,_this.label,_this.color);
}

@override
String toString() {
  final _this = this as CategoryMeta;
  return 'CategoryMeta(key: ${_this.key}, label: ${_this.label}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $CategoryMetaCopyWith<$Res>  {
  factory $CategoryMetaCopyWith(CategoryMeta value, $Res Function(CategoryMeta) _then) = _$CategoryMetaCopyWithImpl;
@useResult
$Res call({
 String key, String label, String color
});




}
/// @nodoc
class _$CategoryMetaCopyWithImpl<$Res>
    implements $CategoryMetaCopyWith<$Res> {
  _$CategoryMetaCopyWithImpl(this._self, this._then);

  final CategoryMeta _self;
  final $Res Function(CategoryMeta) _then;

/// Create a copy of CategoryMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? color = null,}) {
  return _then(CategoryMeta(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryMeta].
extension CategoryMetaPatterns on CategoryMeta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryMeta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryMeta value)  $default,){
final _that = this;
switch (_that) {
case _CategoryMeta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryMeta value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryMeta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryMeta() when $default != null:
return $default(_that.key,_that.label,_that.color);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String color)  $default,) {final _that = this;
switch (_that) {
case _CategoryMeta():
return $default(_that.key,_that.label,_that.color);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String color)?  $default,) {final _that = this;
switch (_that) {
case _CategoryMeta() when $default != null:
return $default(_that.key,_that.label,_that.color);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryMeta implements CategoryMeta {
  const _CategoryMeta({required this.key, required this.label, required this.color});
  

@override final  String key;
@override final  String label;
@override final  String color;

/// Create a copy of CategoryMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryMetaCopyWith<_CategoryMeta> get copyWith => __$CategoryMetaCopyWithImpl<_CategoryMeta>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryMeta&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,label,color);
}

@override
String toString() {
    return 'CategoryMeta(key: $key, label: $label, color: $color)';
}


}

/// @nodoc
abstract mixin class _$CategoryMetaCopyWith<$Res> implements $CategoryMetaCopyWith<$Res> {
  factory _$CategoryMetaCopyWith(_CategoryMeta value, $Res Function(_CategoryMeta) _then) = __$CategoryMetaCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String color
});




}
/// @nodoc
class __$CategoryMetaCopyWithImpl<$Res>
    implements _$CategoryMetaCopyWith<$Res> {
  __$CategoryMetaCopyWithImpl(this._self, this._then);

  final _CategoryMeta _self;
  final $Res Function(_CategoryMeta) _then;

/// Create a copy of CategoryMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? color = null,}) {
  return _then(_CategoryMeta(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
