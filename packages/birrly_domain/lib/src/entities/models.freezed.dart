// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrigTx {

 String get type; String get category; String? get description;
/// Create a copy of OrigTx
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrigTxCopyWith<OrigTx> get copyWith => _$OrigTxCopyWithImpl<OrigTx>(this as OrigTx, _$identity);

  /// Serializes this OrigTx to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrigTx;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrigTx&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrigTx;
  return Object.hash(runtimeType,_this.type,_this.category,_this.description);
}

@override
String toString() {
  final _this = this as OrigTx;
  return 'OrigTx(type: ${_this.type}, category: ${_this.category}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $OrigTxCopyWith<$Res>  {
  factory $OrigTxCopyWith(OrigTx value, $Res Function(OrigTx) _then) = _$OrigTxCopyWithImpl;
@useResult
$Res call({
 String type, String category, String? description
});




}
/// @nodoc
class _$OrigTxCopyWithImpl<$Res>
    implements $OrigTxCopyWith<$Res> {
  _$OrigTxCopyWithImpl(this._self, this._then);

  final OrigTx _self;
  final $Res Function(OrigTx) _then;

/// Create a copy of OrigTx
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? category = null,Object? description = freezed,}) {
  return _then(OrigTx(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrigTx].
extension OrigTxPatterns on OrigTx {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrigTx value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrigTx() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrigTx value)  $default,){
final _that = this;
switch (_that) {
case _OrigTx():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrigTx value)?  $default,){
final _that = this;
switch (_that) {
case _OrigTx() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String category,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrigTx() when $default != null:
return $default(_that.type,_that.category,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String category,  String? description)  $default,) {final _that = this;
switch (_that) {
case _OrigTx():
return $default(_that.type,_that.category,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String category,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _OrigTx() when $default != null:
return $default(_that.type,_that.category,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrigTx implements OrigTx {
  const _OrigTx({required this.type, required this.category, this.description});
  factory _OrigTx.fromJson(Map<String, dynamic> json) => _$OrigTxFromJson(json);

@override final  String type;
@override final  String category;
@override final  String? description;

/// Create a copy of OrigTx
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrigTxCopyWith<_OrigTx> get copyWith => __$OrigTxCopyWithImpl<_OrigTx>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrigTxToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrigTx&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,category,description);
}

@override
String toString() {
    return 'OrigTx(type: $type, category: $category, description: $description)';
}


}

/// @nodoc
abstract mixin class _$OrigTxCopyWith<$Res> implements $OrigTxCopyWith<$Res> {
  factory _$OrigTxCopyWith(_OrigTx value, $Res Function(_OrigTx) _then) = __$OrigTxCopyWithImpl;
@override @useResult
$Res call({
 String type, String category, String? description
});




}
/// @nodoc
class __$OrigTxCopyWithImpl<$Res>
    implements _$OrigTxCopyWith<$Res> {
  __$OrigTxCopyWithImpl(this._self, this._then);

  final _OrigTx _self;
  final $Res Function(_OrigTx) _then;

/// Create a copy of OrigTx
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? category = null,Object? description = freezed,}) {
  return _then(_OrigTx(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Transaction {

 String get id; String get accountId; String get type; double get amount;@JsonKey(defaultValue: 0.0) double get fee; String? get counterparty;@JsonKey(defaultValue: '') String get description;@JsonKey(defaultValue: 'other') String get category; String get date;@JsonKey(defaultValue: 0.0) double get balanceAfter; String? get txRef;@JsonKey(defaultValue: '') String get smsId; String? get note; String? get pairedWith; OrigTx? get orig; bool? get noPair; String? get refundOf;@JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson) List<String>? get refundTargets; String? get goalId; bool? get merged; bool? get excluded;
/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCopyWith<Transaction> get copyWith => _$TransactionCopyWithImpl<Transaction>(this as Transaction, _$identity);

  /// Serializes this Transaction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Transaction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Transaction&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.fee, _this.fee) || other.fee == _this.fee)&&(identical(other.counterparty, _this.counterparty) || other.counterparty == _this.counterparty)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.balanceAfter, _this.balanceAfter) || other.balanceAfter == _this.balanceAfter)&&(identical(other.txRef, _this.txRef) || other.txRef == _this.txRef)&&(identical(other.smsId, _this.smsId) || other.smsId == _this.smsId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.pairedWith, _this.pairedWith) || other.pairedWith == _this.pairedWith)&&(identical(other.orig, _this.orig) || other.orig == _this.orig)&&(identical(other.noPair, _this.noPair) || other.noPair == _this.noPair)&&(identical(other.refundOf, _this.refundOf) || other.refundOf == _this.refundOf)&&const DeepCollectionEquality().equals(other.refundTargets, _this.refundTargets)&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.merged, _this.merged) || other.merged == _this.merged)&&(identical(other.excluded, _this.excluded) || other.excluded == _this.excluded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Transaction;
  return Object.hashAll([runtimeType,_this.id,_this.accountId,_this.type,_this.amount,_this.fee,_this.counterparty,_this.description,_this.category,_this.date,_this.balanceAfter,_this.txRef,_this.smsId,_this.note,_this.pairedWith,_this.orig,_this.noPair,_this.refundOf,const DeepCollectionEquality().hash(_this.refundTargets),_this.goalId,_this.merged,_this.excluded]);
}

@override
String toString() {
  final _this = this as Transaction;
  return 'Transaction(id: ${_this.id}, accountId: ${_this.accountId}, type: ${_this.type}, amount: ${_this.amount}, fee: ${_this.fee}, counterparty: ${_this.counterparty}, description: ${_this.description}, category: ${_this.category}, date: ${_this.date}, balanceAfter: ${_this.balanceAfter}, txRef: ${_this.txRef}, smsId: ${_this.smsId}, note: ${_this.note}, pairedWith: ${_this.pairedWith}, orig: ${_this.orig}, noPair: ${_this.noPair}, refundOf: ${_this.refundOf}, refundTargets: ${_this.refundTargets}, goalId: ${_this.goalId}, merged: ${_this.merged}, excluded: ${_this.excluded})';
}


}

/// @nodoc
abstract mixin class $TransactionCopyWith<$Res>  {
  factory $TransactionCopyWith(Transaction value, $Res Function(Transaction) _then) = _$TransactionCopyWithImpl;
@useResult
$Res call({
 String id, String accountId, String type, double amount,@JsonKey(defaultValue: 0.0) double fee, String? counterparty,@JsonKey(defaultValue: '') String description,@JsonKey(defaultValue: 'other') String category, String date,@JsonKey(defaultValue: 0.0) double balanceAfter, String? txRef,@JsonKey(defaultValue: '') String smsId, String? note, String? pairedWith, OrigTx? orig, bool? noPair, String? refundOf,@JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson) List<String>? refundTargets, String? goalId, bool? merged, bool? excluded
});


$OrigTxCopyWith<$Res>? get orig;

}
/// @nodoc
class _$TransactionCopyWithImpl<$Res>
    implements $TransactionCopyWith<$Res> {
  _$TransactionCopyWithImpl(this._self, this._then);

  final Transaction _self;
  final $Res Function(Transaction) _then;

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? accountId = null,Object? type = null,Object? amount = null,Object? fee = null,Object? counterparty = freezed,Object? description = null,Object? category = null,Object? date = null,Object? balanceAfter = null,Object? txRef = freezed,Object? smsId = null,Object? note = freezed,Object? pairedWith = freezed,Object? orig = freezed,Object? noPair = freezed,Object? refundOf = freezed,Object? refundTargets = freezed,Object? goalId = freezed,Object? merged = freezed,Object? excluded = freezed,}) {
  return _then(Transaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as double,counterparty: freezed == counterparty ? _self.counterparty : counterparty // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as double,txRef: freezed == txRef ? _self.txRef : txRef // ignore: cast_nullable_to_non_nullable
as String?,smsId: null == smsId ? _self.smsId : smsId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,pairedWith: freezed == pairedWith ? _self.pairedWith : pairedWith // ignore: cast_nullable_to_non_nullable
as String?,orig: freezed == orig ? _self.orig : orig // ignore: cast_nullable_to_non_nullable
as OrigTx?,noPair: freezed == noPair ? _self.noPair : noPair // ignore: cast_nullable_to_non_nullable
as bool?,refundOf: freezed == refundOf ? _self.refundOf : refundOf // ignore: cast_nullable_to_non_nullable
as String?,refundTargets: freezed == refundTargets ? _self.refundTargets : refundTargets // ignore: cast_nullable_to_non_nullable
as List<String>?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,merged: freezed == merged ? _self.merged : merged // ignore: cast_nullable_to_non_nullable
as bool?,excluded: freezed == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrigTxCopyWith<$Res>? get orig {
    if (_self.orig == null) {
    return null;
  }

  return $OrigTxCopyWith<$Res>(_self.orig!, (value) {
    return _then(_self.copyWith(orig: value));
  });
}
}


/// Adds pattern-matching-related methods to [Transaction].
extension TransactionPatterns on Transaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Transaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Transaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Transaction value)  $default,){
final _that = this;
switch (_that) {
case _Transaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Transaction value)?  $default,){
final _that = this;
switch (_that) {
case _Transaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String accountId,  String type,  double amount, @JsonKey(defaultValue: 0.0)  double fee,  String? counterparty, @JsonKey(defaultValue: '')  String description, @JsonKey(defaultValue: 'other')  String category,  String date, @JsonKey(defaultValue: 0.0)  double balanceAfter,  String? txRef, @JsonKey(defaultValue: '')  String smsId,  String? note,  String? pairedWith,  OrigTx? orig,  bool? noPair,  String? refundOf, @JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson)  List<String>? refundTargets,  String? goalId,  bool? merged,  bool? excluded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Transaction() when $default != null:
return $default(_that.id,_that.accountId,_that.type,_that.amount,_that.fee,_that.counterparty,_that.description,_that.category,_that.date,_that.balanceAfter,_that.txRef,_that.smsId,_that.note,_that.pairedWith,_that.orig,_that.noPair,_that.refundOf,_that.refundTargets,_that.goalId,_that.merged,_that.excluded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String accountId,  String type,  double amount, @JsonKey(defaultValue: 0.0)  double fee,  String? counterparty, @JsonKey(defaultValue: '')  String description, @JsonKey(defaultValue: 'other')  String category,  String date, @JsonKey(defaultValue: 0.0)  double balanceAfter,  String? txRef, @JsonKey(defaultValue: '')  String smsId,  String? note,  String? pairedWith,  OrigTx? orig,  bool? noPair,  String? refundOf, @JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson)  List<String>? refundTargets,  String? goalId,  bool? merged,  bool? excluded)  $default,) {final _that = this;
switch (_that) {
case _Transaction():
return $default(_that.id,_that.accountId,_that.type,_that.amount,_that.fee,_that.counterparty,_that.description,_that.category,_that.date,_that.balanceAfter,_that.txRef,_that.smsId,_that.note,_that.pairedWith,_that.orig,_that.noPair,_that.refundOf,_that.refundTargets,_that.goalId,_that.merged,_that.excluded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String accountId,  String type,  double amount, @JsonKey(defaultValue: 0.0)  double fee,  String? counterparty, @JsonKey(defaultValue: '')  String description, @JsonKey(defaultValue: 'other')  String category,  String date, @JsonKey(defaultValue: 0.0)  double balanceAfter,  String? txRef, @JsonKey(defaultValue: '')  String smsId,  String? note,  String? pairedWith,  OrigTx? orig,  bool? noPair,  String? refundOf, @JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson)  List<String>? refundTargets,  String? goalId,  bool? merged,  bool? excluded)?  $default,) {final _that = this;
switch (_that) {
case _Transaction() when $default != null:
return $default(_that.id,_that.accountId,_that.type,_that.amount,_that.fee,_that.counterparty,_that.description,_that.category,_that.date,_that.balanceAfter,_that.txRef,_that.smsId,_that.note,_that.pairedWith,_that.orig,_that.noPair,_that.refundOf,_that.refundTargets,_that.goalId,_that.merged,_that.excluded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Transaction extends Transaction {
  const _Transaction({required this.id, required this.accountId, required this.type, required this.amount, @JsonKey(defaultValue: 0.0) required this.fee, this.counterparty, @JsonKey(defaultValue: '') required this.description, @JsonKey(defaultValue: 'other') required this.category, required this.date, @JsonKey(defaultValue: 0.0) required this.balanceAfter, this.txRef, @JsonKey(defaultValue: '') required this.smsId, this.note, this.pairedWith, this.orig, this.noPair, this.refundOf, @JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson) this.refundTargets, this.goalId, this.merged, this.excluded}): super._();
  factory _Transaction.fromJson(Map<String, dynamic> json) => _$TransactionFromJson(json);

@override final  String id;
@override final  String accountId;
@override final  String type;
@override final  double amount;
@override@JsonKey(defaultValue: 0.0) final  double fee;
@override final  String? counterparty;
@override@JsonKey(defaultValue: '') final  String description;
@override@JsonKey(defaultValue: 'other') final  String category;
@override final  String date;
@override@JsonKey(defaultValue: 0.0) final  double balanceAfter;
@override final  String? txRef;
@override@JsonKey(defaultValue: '') final  String smsId;
@override final  String? note;
@override final  String? pairedWith;
@override final  OrigTx? orig;
@override final  bool? noPair;
@override final  String? refundOf;
@override@JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson) final  List<String>? refundTargets;
@override final  String? goalId;
@override final  bool? merged;
@override final  bool? excluded;

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCopyWith<_Transaction> get copyWith => __$TransactionCopyWithImpl<_Transaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transaction&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.fee, fee) || other.fee == fee)&&(identical(other.counterparty, counterparty) || other.counterparty == counterparty)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.date, date) || other.date == date)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.txRef, txRef) || other.txRef == txRef)&&(identical(other.smsId, smsId) || other.smsId == smsId)&&(identical(other.note, note) || other.note == note)&&(identical(other.pairedWith, pairedWith) || other.pairedWith == pairedWith)&&(identical(other.orig, orig) || other.orig == orig)&&(identical(other.noPair, noPair) || other.noPair == noPair)&&(identical(other.refundOf, refundOf) || other.refundOf == refundOf)&&const DeepCollectionEquality().equals(other.refundTargets, refundTargets)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.merged, merged) || other.merged == merged)&&(identical(other.excluded, excluded) || other.excluded == excluded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,accountId,type,amount,fee,counterparty,description,category,date,balanceAfter,txRef,smsId,note,pairedWith,orig,noPair,refundOf,const DeepCollectionEquality().hash(refundTargets),goalId,merged,excluded]);
}

@override
String toString() {
    return 'Transaction(id: $id, accountId: $accountId, type: $type, amount: $amount, fee: $fee, counterparty: $counterparty, description: $description, category: $category, date: $date, balanceAfter: $balanceAfter, txRef: $txRef, smsId: $smsId, note: $note, pairedWith: $pairedWith, orig: $orig, noPair: $noPair, refundOf: $refundOf, refundTargets: $refundTargets, goalId: $goalId, merged: $merged, excluded: $excluded)';
}


}

/// @nodoc
abstract mixin class _$TransactionCopyWith<$Res> implements $TransactionCopyWith<$Res> {
  factory _$TransactionCopyWith(_Transaction value, $Res Function(_Transaction) _then) = __$TransactionCopyWithImpl;
@override @useResult
$Res call({
 String id, String accountId, String type, double amount,@JsonKey(defaultValue: 0.0) double fee, String? counterparty,@JsonKey(defaultValue: '') String description,@JsonKey(defaultValue: 'other') String category, String date,@JsonKey(defaultValue: 0.0) double balanceAfter, String? txRef,@JsonKey(defaultValue: '') String smsId, String? note, String? pairedWith, OrigTx? orig, bool? noPair, String? refundOf,@JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson) List<String>? refundTargets, String? goalId, bool? merged, bool? excluded
});


@override $OrigTxCopyWith<$Res>? get orig;

}
/// @nodoc
class __$TransactionCopyWithImpl<$Res>
    implements _$TransactionCopyWith<$Res> {
  __$TransactionCopyWithImpl(this._self, this._then);

  final _Transaction _self;
  final $Res Function(_Transaction) _then;

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? accountId = null,Object? type = null,Object? amount = null,Object? fee = null,Object? counterparty = freezed,Object? description = null,Object? category = null,Object? date = null,Object? balanceAfter = null,Object? txRef = freezed,Object? smsId = null,Object? note = freezed,Object? pairedWith = freezed,Object? orig = freezed,Object? noPair = freezed,Object? refundOf = freezed,Object? refundTargets = freezed,Object? goalId = freezed,Object? merged = freezed,Object? excluded = freezed,}) {
  return _then(_Transaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as double,counterparty: freezed == counterparty ? _self.counterparty : counterparty // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as double,txRef: freezed == txRef ? _self.txRef : txRef // ignore: cast_nullable_to_non_nullable
as String?,smsId: null == smsId ? _self.smsId : smsId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,pairedWith: freezed == pairedWith ? _self.pairedWith : pairedWith // ignore: cast_nullable_to_non_nullable
as String?,orig: freezed == orig ? _self.orig : orig // ignore: cast_nullable_to_non_nullable
as OrigTx?,noPair: freezed == noPair ? _self.noPair : noPair // ignore: cast_nullable_to_non_nullable
as bool?,refundOf: freezed == refundOf ? _self.refundOf : refundOf // ignore: cast_nullable_to_non_nullable
as String?,refundTargets: freezed == refundTargets ? _self.refundTargets : refundTargets // ignore: cast_nullable_to_non_nullable
as List<String>?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,merged: freezed == merged ? _self.merged : merged // ignore: cast_nullable_to_non_nullable
as bool?,excluded: freezed == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrigTxCopyWith<$Res>? get orig {
    if (_self.orig == null) {
    return null;
  }

  return $OrigTxCopyWith<$Res>(_self.orig!, (value) {
    return _then(_self.copyWith(orig: value));
  });
}
}


/// @nodoc
mixin _$Account {

 String get id; String get name;@JsonKey(readValue: _accountBankId) String get bankId;@JsonKey(readValue: _accountKind) String get kind; String? get lastFour; double get balance; String get lastUpdated; bool get isHidden;@JsonKey(defaultValue: '#4A6FA5') String get color;
/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCopyWith<Account> get copyWith => _$AccountCopyWithImpl<Account>(this as Account, _$identity);

  /// Serializes this Account to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Account;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Account&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.bankId, _this.bankId) || other.bankId == _this.bankId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.lastFour, _this.lastFour) || other.lastFour == _this.lastFour)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.lastUpdated, _this.lastUpdated) || other.lastUpdated == _this.lastUpdated)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Account;
  return Object.hash(runtimeType,_this.id,_this.name,_this.bankId,_this.kind,_this.lastFour,_this.balance,_this.lastUpdated,_this.isHidden,_this.color);
}

@override
String toString() {
  final _this = this as Account;
  return 'Account(id: ${_this.id}, name: ${_this.name}, bankId: ${_this.bankId}, kind: ${_this.kind}, lastFour: ${_this.lastFour}, balance: ${_this.balance}, lastUpdated: ${_this.lastUpdated}, isHidden: ${_this.isHidden}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $AccountCopyWith<$Res>  {
  factory $AccountCopyWith(Account value, $Res Function(Account) _then) = _$AccountCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(readValue: _accountBankId) String bankId,@JsonKey(readValue: _accountKind) String kind, String? lastFour, double balance, String lastUpdated, bool isHidden,@JsonKey(defaultValue: '#4A6FA5') String color
});




}
/// @nodoc
class _$AccountCopyWithImpl<$Res>
    implements $AccountCopyWith<$Res> {
  _$AccountCopyWithImpl(this._self, this._then);

  final Account _self;
  final $Res Function(Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? bankId = null,Object? kind = null,Object? lastFour = freezed,Object? balance = null,Object? lastUpdated = null,Object? isHidden = null,Object? color = null,}) {
  return _then(Account(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bankId: null == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,lastFour: freezed == lastFour ? _self.lastFour : lastFour // ignore: cast_nullable_to_non_nullable
as String?,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Account].
extension AccountPatterns on Account {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Account value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Account value)  $default,){
final _that = this;
switch (_that) {
case _Account():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Account value)?  $default,){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(readValue: _accountBankId)  String bankId, @JsonKey(readValue: _accountKind)  String kind,  String? lastFour,  double balance,  String lastUpdated,  bool isHidden, @JsonKey(defaultValue: '#4A6FA5')  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.id,_that.name,_that.bankId,_that.kind,_that.lastFour,_that.balance,_that.lastUpdated,_that.isHidden,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(readValue: _accountBankId)  String bankId, @JsonKey(readValue: _accountKind)  String kind,  String? lastFour,  double balance,  String lastUpdated,  bool isHidden, @JsonKey(defaultValue: '#4A6FA5')  String color)  $default,) {final _that = this;
switch (_that) {
case _Account():
return $default(_that.id,_that.name,_that.bankId,_that.kind,_that.lastFour,_that.balance,_that.lastUpdated,_that.isHidden,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(readValue: _accountBankId)  String bankId, @JsonKey(readValue: _accountKind)  String kind,  String? lastFour,  double balance,  String lastUpdated,  bool isHidden, @JsonKey(defaultValue: '#4A6FA5')  String color)?  $default,) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.id,_that.name,_that.bankId,_that.kind,_that.lastFour,_that.balance,_that.lastUpdated,_that.isHidden,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Account implements Account {
  const _Account({required this.id, required this.name, @JsonKey(readValue: _accountBankId) required this.bankId, @JsonKey(readValue: _accountKind) required this.kind, this.lastFour, required this.balance, required this.lastUpdated, this.isHidden = false, @JsonKey(defaultValue: '#4A6FA5') required this.color});
  factory _Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(readValue: _accountBankId) final  String bankId;
@override@JsonKey(readValue: _accountKind) final  String kind;
@override final  String? lastFour;
@override final  double balance;
@override final  String lastUpdated;
@override@JsonKey() final  bool isHidden;
@override@JsonKey(defaultValue: '#4A6FA5') final  String color;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCopyWith<_Account> get copyWith => __$AccountCopyWithImpl<_Account>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Account&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.bankId, bankId) || other.bankId == bankId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.lastFour, lastFour) || other.lastFour == lastFour)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,bankId,kind,lastFour,balance,lastUpdated,isHidden,color);
}

@override
String toString() {
    return 'Account(id: $id, name: $name, bankId: $bankId, kind: $kind, lastFour: $lastFour, balance: $balance, lastUpdated: $lastUpdated, isHidden: $isHidden, color: $color)';
}


}

/// @nodoc
abstract mixin class _$AccountCopyWith<$Res> implements $AccountCopyWith<$Res> {
  factory _$AccountCopyWith(_Account value, $Res Function(_Account) _then) = __$AccountCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(readValue: _accountBankId) String bankId,@JsonKey(readValue: _accountKind) String kind, String? lastFour, double balance, String lastUpdated, bool isHidden,@JsonKey(defaultValue: '#4A6FA5') String color
});




}
/// @nodoc
class __$AccountCopyWithImpl<$Res>
    implements _$AccountCopyWith<$Res> {
  __$AccountCopyWithImpl(this._self, this._then);

  final _Account _self;
  final $Res Function(_Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? bankId = null,Object? kind = null,Object? lastFour = freezed,Object? balance = null,Object? lastUpdated = null,Object? isHidden = null,Object? color = null,}) {
  return _then(_Account(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bankId: null == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,lastFour: freezed == lastFour ? _self.lastFour : lastFour // ignore: cast_nullable_to_non_nullable
as String?,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Goal {

 String get id; String get name; double get targetAmount; double get allocatedAmount;@JsonKey(defaultValue: '#1F6E58') String get color; String get createdAt; String? get deadline; bool get withdrawn; double get withdrawnAmount; String? get withdrawnAt;
/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCopyWith<Goal> get copyWith => _$GoalCopyWithImpl<Goal>(this as Goal, _$identity);

  /// Serializes this Goal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Goal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Goal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.allocatedAmount, _this.allocatedAmount) || other.allocatedAmount == _this.allocatedAmount)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&(identical(other.withdrawn, _this.withdrawn) || other.withdrawn == _this.withdrawn)&&(identical(other.withdrawnAmount, _this.withdrawnAmount) || other.withdrawnAmount == _this.withdrawnAmount)&&(identical(other.withdrawnAt, _this.withdrawnAt) || other.withdrawnAt == _this.withdrawnAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Goal;
  return Object.hash(runtimeType,_this.id,_this.name,_this.targetAmount,_this.allocatedAmount,_this.color,_this.createdAt,_this.deadline,_this.withdrawn,_this.withdrawnAmount,_this.withdrawnAt);
}

@override
String toString() {
  final _this = this as Goal;
  return 'Goal(id: ${_this.id}, name: ${_this.name}, targetAmount: ${_this.targetAmount}, allocatedAmount: ${_this.allocatedAmount}, color: ${_this.color}, createdAt: ${_this.createdAt}, deadline: ${_this.deadline}, withdrawn: ${_this.withdrawn}, withdrawnAmount: ${_this.withdrawnAmount}, withdrawnAt: ${_this.withdrawnAt})';
}


}

/// @nodoc
abstract mixin class $GoalCopyWith<$Res>  {
  factory $GoalCopyWith(Goal value, $Res Function(Goal) _then) = _$GoalCopyWithImpl;
@useResult
$Res call({
 String id, String name, double targetAmount, double allocatedAmount,@JsonKey(defaultValue: '#1F6E58') String color, String createdAt, String? deadline, bool withdrawn, double withdrawnAmount, String? withdrawnAt
});




}
/// @nodoc
class _$GoalCopyWithImpl<$Res>
    implements $GoalCopyWith<$Res> {
  _$GoalCopyWithImpl(this._self, this._then);

  final Goal _self;
  final $Res Function(Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? targetAmount = null,Object? allocatedAmount = null,Object? color = null,Object? createdAt = null,Object? deadline = freezed,Object? withdrawn = null,Object? withdrawnAmount = null,Object? withdrawnAt = freezed,}) {
  return _then(Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,allocatedAmount: null == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as double,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as String?,withdrawn: null == withdrawn ? _self.withdrawn : withdrawn // ignore: cast_nullable_to_non_nullable
as bool,withdrawnAmount: null == withdrawnAmount ? _self.withdrawnAmount : withdrawnAmount // ignore: cast_nullable_to_non_nullable
as double,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Goal].
extension GoalPatterns on Goal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Goal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Goal value)  $default,){
final _that = this;
switch (_that) {
case _Goal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Goal value)?  $default,){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double targetAmount,  double allocatedAmount, @JsonKey(defaultValue: '#1F6E58')  String color,  String createdAt,  String? deadline,  bool withdrawn,  double withdrawnAmount,  String? withdrawnAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.name,_that.targetAmount,_that.allocatedAmount,_that.color,_that.createdAt,_that.deadline,_that.withdrawn,_that.withdrawnAmount,_that.withdrawnAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double targetAmount,  double allocatedAmount, @JsonKey(defaultValue: '#1F6E58')  String color,  String createdAt,  String? deadline,  bool withdrawn,  double withdrawnAmount,  String? withdrawnAt)  $default,) {final _that = this;
switch (_that) {
case _Goal():
return $default(_that.id,_that.name,_that.targetAmount,_that.allocatedAmount,_that.color,_that.createdAt,_that.deadline,_that.withdrawn,_that.withdrawnAmount,_that.withdrawnAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double targetAmount,  double allocatedAmount, @JsonKey(defaultValue: '#1F6E58')  String color,  String createdAt,  String? deadline,  bool withdrawn,  double withdrawnAmount,  String? withdrawnAt)?  $default,) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.name,_that.targetAmount,_that.allocatedAmount,_that.color,_that.createdAt,_that.deadline,_that.withdrawn,_that.withdrawnAmount,_that.withdrawnAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Goal implements Goal {
  const _Goal({required this.id, required this.name, required this.targetAmount, required this.allocatedAmount, @JsonKey(defaultValue: '#1F6E58') required this.color, required this.createdAt, this.deadline, this.withdrawn = false, this.withdrawnAmount = 0.0, this.withdrawnAt});
  factory _Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);

@override final  String id;
@override final  String name;
@override final  double targetAmount;
@override final  double allocatedAmount;
@override@JsonKey(defaultValue: '#1F6E58') final  String color;
@override final  String createdAt;
@override final  String? deadline;
@override@JsonKey() final  bool withdrawn;
@override@JsonKey() final  double withdrawnAmount;
@override final  String? withdrawnAt;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalCopyWith<_Goal> get copyWith => __$GoalCopyWithImpl<_Goal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Goal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.allocatedAmount, allocatedAmount) || other.allocatedAmount == allocatedAmount)&&(identical(other.color, color) || other.color == color)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.withdrawn, withdrawn) || other.withdrawn == withdrawn)&&(identical(other.withdrawnAmount, withdrawnAmount) || other.withdrawnAmount == withdrawnAmount)&&(identical(other.withdrawnAt, withdrawnAt) || other.withdrawnAt == withdrawnAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,targetAmount,allocatedAmount,color,createdAt,deadline,withdrawn,withdrawnAmount,withdrawnAt);
}

@override
String toString() {
    return 'Goal(id: $id, name: $name, targetAmount: $targetAmount, allocatedAmount: $allocatedAmount, color: $color, createdAt: $createdAt, deadline: $deadline, withdrawn: $withdrawn, withdrawnAmount: $withdrawnAmount, withdrawnAt: $withdrawnAt)';
}


}

/// @nodoc
abstract mixin class _$GoalCopyWith<$Res> implements $GoalCopyWith<$Res> {
  factory _$GoalCopyWith(_Goal value, $Res Function(_Goal) _then) = __$GoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double targetAmount, double allocatedAmount,@JsonKey(defaultValue: '#1F6E58') String color, String createdAt, String? deadline, bool withdrawn, double withdrawnAmount, String? withdrawnAt
});




}
/// @nodoc
class __$GoalCopyWithImpl<$Res>
    implements _$GoalCopyWith<$Res> {
  __$GoalCopyWithImpl(this._self, this._then);

  final _Goal _self;
  final $Res Function(_Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? targetAmount = null,Object? allocatedAmount = null,Object? color = null,Object? createdAt = null,Object? deadline = freezed,Object? withdrawn = null,Object? withdrawnAmount = null,Object? withdrawnAt = freezed,}) {
  return _then(_Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,allocatedAmount: null == allocatedAmount ? _self.allocatedAmount : allocatedAmount // ignore: cast_nullable_to_non_nullable
as double,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as String?,withdrawn: null == withdrawn ? _self.withdrawn : withdrawn // ignore: cast_nullable_to_non_nullable
as bool,withdrawnAmount: null == withdrawnAmount ? _self.withdrawnAmount : withdrawnAmount // ignore: cast_nullable_to_non_nullable
as double,withdrawnAt: freezed == withdrawnAt ? _self.withdrawnAt : withdrawnAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Budget {

 String get id; String get category; double get amount;@JsonKey(defaultValue: 'monthly') String get period; bool get rollover; double get rolloverBalance; String? get lastProcessedPeriod;
/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetCopyWith<Budget> get copyWith => _$BudgetCopyWithImpl<Budget>(this as Budget, _$identity);

  /// Serializes this Budget to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Budget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Budget&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.rollover, _this.rollover) || other.rollover == _this.rollover)&&(identical(other.rolloverBalance, _this.rolloverBalance) || other.rolloverBalance == _this.rolloverBalance)&&(identical(other.lastProcessedPeriod, _this.lastProcessedPeriod) || other.lastProcessedPeriod == _this.lastProcessedPeriod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Budget;
  return Object.hash(runtimeType,_this.id,_this.category,_this.amount,_this.period,_this.rollover,_this.rolloverBalance,_this.lastProcessedPeriod);
}

@override
String toString() {
  final _this = this as Budget;
  return 'Budget(id: ${_this.id}, category: ${_this.category}, amount: ${_this.amount}, period: ${_this.period}, rollover: ${_this.rollover}, rolloverBalance: ${_this.rolloverBalance}, lastProcessedPeriod: ${_this.lastProcessedPeriod})';
}


}

/// @nodoc
abstract mixin class $BudgetCopyWith<$Res>  {
  factory $BudgetCopyWith(Budget value, $Res Function(Budget) _then) = _$BudgetCopyWithImpl;
@useResult
$Res call({
 String id, String category, double amount,@JsonKey(defaultValue: 'monthly') String period, bool rollover, double rolloverBalance, String? lastProcessedPeriod
});




}
/// @nodoc
class _$BudgetCopyWithImpl<$Res>
    implements $BudgetCopyWith<$Res> {
  _$BudgetCopyWithImpl(this._self, this._then);

  final Budget _self;
  final $Res Function(Budget) _then;

/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? amount = null,Object? period = null,Object? rollover = null,Object? rolloverBalance = null,Object? lastProcessedPeriod = freezed,}) {
  return _then(Budget(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,rollover: null == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool,rolloverBalance: null == rolloverBalance ? _self.rolloverBalance : rolloverBalance // ignore: cast_nullable_to_non_nullable
as double,lastProcessedPeriod: freezed == lastProcessedPeriod ? _self.lastProcessedPeriod : lastProcessedPeriod // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Budget].
extension BudgetPatterns on Budget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Budget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Budget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Budget value)  $default,){
final _that = this;
switch (_that) {
case _Budget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Budget value)?  $default,){
final _that = this;
switch (_that) {
case _Budget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  double amount, @JsonKey(defaultValue: 'monthly')  String period,  bool rollover,  double rolloverBalance,  String? lastProcessedPeriod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Budget() when $default != null:
return $default(_that.id,_that.category,_that.amount,_that.period,_that.rollover,_that.rolloverBalance,_that.lastProcessedPeriod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  double amount, @JsonKey(defaultValue: 'monthly')  String period,  bool rollover,  double rolloverBalance,  String? lastProcessedPeriod)  $default,) {final _that = this;
switch (_that) {
case _Budget():
return $default(_that.id,_that.category,_that.amount,_that.period,_that.rollover,_that.rolloverBalance,_that.lastProcessedPeriod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  double amount, @JsonKey(defaultValue: 'monthly')  String period,  bool rollover,  double rolloverBalance,  String? lastProcessedPeriod)?  $default,) {final _that = this;
switch (_that) {
case _Budget() when $default != null:
return $default(_that.id,_that.category,_that.amount,_that.period,_that.rollover,_that.rolloverBalance,_that.lastProcessedPeriod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Budget implements Budget {
  const _Budget({required this.id, required this.category, required this.amount, @JsonKey(defaultValue: 'monthly') required this.period, this.rollover = false, this.rolloverBalance = 0.0, this.lastProcessedPeriod});
  factory _Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);

@override final  String id;
@override final  String category;
@override final  double amount;
@override@JsonKey(defaultValue: 'monthly') final  String period;
@override@JsonKey() final  bool rollover;
@override@JsonKey() final  double rolloverBalance;
@override final  String? lastProcessedPeriod;

/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetCopyWith<_Budget> get copyWith => __$BudgetCopyWithImpl<_Budget>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Budget&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.period, period) || other.period == period)&&(identical(other.rollover, rollover) || other.rollover == rollover)&&(identical(other.rolloverBalance, rolloverBalance) || other.rolloverBalance == rolloverBalance)&&(identical(other.lastProcessedPeriod, lastProcessedPeriod) || other.lastProcessedPeriod == lastProcessedPeriod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,amount,period,rollover,rolloverBalance,lastProcessedPeriod);
}

@override
String toString() {
    return 'Budget(id: $id, category: $category, amount: $amount, period: $period, rollover: $rollover, rolloverBalance: $rolloverBalance, lastProcessedPeriod: $lastProcessedPeriod)';
}


}

/// @nodoc
abstract mixin class _$BudgetCopyWith<$Res> implements $BudgetCopyWith<$Res> {
  factory _$BudgetCopyWith(_Budget value, $Res Function(_Budget) _then) = __$BudgetCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, double amount,@JsonKey(defaultValue: 'monthly') String period, bool rollover, double rolloverBalance, String? lastProcessedPeriod
});




}
/// @nodoc
class __$BudgetCopyWithImpl<$Res>
    implements _$BudgetCopyWith<$Res> {
  __$BudgetCopyWithImpl(this._self, this._then);

  final _Budget _self;
  final $Res Function(_Budget) _then;

/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? amount = null,Object? period = null,Object? rollover = null,Object? rolloverBalance = null,Object? lastProcessedPeriod = freezed,}) {
  return _then(_Budget(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,rollover: null == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool,rolloverBalance: null == rolloverBalance ? _self.rolloverBalance : rolloverBalance // ignore: cast_nullable_to_non_nullable
as double,lastProcessedPeriod: freezed == lastProcessedPeriod ? _self.lastProcessedPeriod : lastProcessedPeriod // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Equb {

 String get id; String get name; double get amount;@JsonKey(defaultValue: 'weekly') String get frequency; int get members; String get startDate;@JsonKey(defaultValue: <int>[]) List<int> get paidCycles; Map<String, String>? get paidAt; int? get payoutCycle; bool get payoutReceived;@JsonKey(defaultValue: '#D99B26') String get color;
/// Create a copy of Equb
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EqubCopyWith<Equb> get copyWith => _$EqubCopyWithImpl<Equb>(this as Equb, _$identity);

  /// Serializes this Equb to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Equb;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Equb&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.members, _this.members) || other.members == _this.members)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&const DeepCollectionEquality().equals(other.paidCycles, _this.paidCycles)&&const DeepCollectionEquality().equals(other.paidAt, _this.paidAt)&&(identical(other.payoutCycle, _this.payoutCycle) || other.payoutCycle == _this.payoutCycle)&&(identical(other.payoutReceived, _this.payoutReceived) || other.payoutReceived == _this.payoutReceived)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Equb;
  return Object.hash(runtimeType,_this.id,_this.name,_this.amount,_this.frequency,_this.members,_this.startDate,const DeepCollectionEquality().hash(_this.paidCycles),const DeepCollectionEquality().hash(_this.paidAt),_this.payoutCycle,_this.payoutReceived,_this.color);
}

@override
String toString() {
  final _this = this as Equb;
  return 'Equb(id: ${_this.id}, name: ${_this.name}, amount: ${_this.amount}, frequency: ${_this.frequency}, members: ${_this.members}, startDate: ${_this.startDate}, paidCycles: ${_this.paidCycles}, paidAt: ${_this.paidAt}, payoutCycle: ${_this.payoutCycle}, payoutReceived: ${_this.payoutReceived}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $EqubCopyWith<$Res>  {
  factory $EqubCopyWith(Equb value, $Res Function(Equb) _then) = _$EqubCopyWithImpl;
@useResult
$Res call({
 String id, String name, double amount,@JsonKey(defaultValue: 'weekly') String frequency, int members, String startDate,@JsonKey(defaultValue: <int>[]) List<int> paidCycles, Map<String, String>? paidAt, int? payoutCycle, bool payoutReceived,@JsonKey(defaultValue: '#D99B26') String color
});




}
/// @nodoc
class _$EqubCopyWithImpl<$Res>
    implements $EqubCopyWith<$Res> {
  _$EqubCopyWithImpl(this._self, this._then);

  final Equb _self;
  final $Res Function(Equb) _then;

/// Create a copy of Equb
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? amount = null,Object? frequency = null,Object? members = null,Object? startDate = null,Object? paidCycles = null,Object? paidAt = freezed,Object? payoutCycle = freezed,Object? payoutReceived = null,Object? color = null,}) {
  return _then(Equb(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,paidCycles: null == paidCycles ? _self.paidCycles : paidCycles // ignore: cast_nullable_to_non_nullable
as List<int>,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,payoutCycle: freezed == payoutCycle ? _self.payoutCycle : payoutCycle // ignore: cast_nullable_to_non_nullable
as int?,payoutReceived: null == payoutReceived ? _self.payoutReceived : payoutReceived // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Equb].
extension EqubPatterns on Equb {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Equb value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Equb() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Equb value)  $default,){
final _that = this;
switch (_that) {
case _Equb():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Equb value)?  $default,){
final _that = this;
switch (_that) {
case _Equb() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double amount, @JsonKey(defaultValue: 'weekly')  String frequency,  int members,  String startDate, @JsonKey(defaultValue: <int>[])  List<int> paidCycles,  Map<String, String>? paidAt,  int? payoutCycle,  bool payoutReceived, @JsonKey(defaultValue: '#D99B26')  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Equb() when $default != null:
return $default(_that.id,_that.name,_that.amount,_that.frequency,_that.members,_that.startDate,_that.paidCycles,_that.paidAt,_that.payoutCycle,_that.payoutReceived,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double amount, @JsonKey(defaultValue: 'weekly')  String frequency,  int members,  String startDate, @JsonKey(defaultValue: <int>[])  List<int> paidCycles,  Map<String, String>? paidAt,  int? payoutCycle,  bool payoutReceived, @JsonKey(defaultValue: '#D99B26')  String color)  $default,) {final _that = this;
switch (_that) {
case _Equb():
return $default(_that.id,_that.name,_that.amount,_that.frequency,_that.members,_that.startDate,_that.paidCycles,_that.paidAt,_that.payoutCycle,_that.payoutReceived,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double amount, @JsonKey(defaultValue: 'weekly')  String frequency,  int members,  String startDate, @JsonKey(defaultValue: <int>[])  List<int> paidCycles,  Map<String, String>? paidAt,  int? payoutCycle,  bool payoutReceived, @JsonKey(defaultValue: '#D99B26')  String color)?  $default,) {final _that = this;
switch (_that) {
case _Equb() when $default != null:
return $default(_that.id,_that.name,_that.amount,_that.frequency,_that.members,_that.startDate,_that.paidCycles,_that.paidAt,_that.payoutCycle,_that.payoutReceived,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Equb implements Equb {
  const _Equb({required this.id, required this.name, required this.amount, @JsonKey(defaultValue: 'weekly') required this.frequency, required this.members, required this.startDate, @JsonKey(defaultValue: <int>[]) required this.paidCycles, this.paidAt, this.payoutCycle, this.payoutReceived = false, @JsonKey(defaultValue: '#D99B26') required this.color});
  factory _Equb.fromJson(Map<String, dynamic> json) => _$EqubFromJson(json);

@override final  String id;
@override final  String name;
@override final  double amount;
@override@JsonKey(defaultValue: 'weekly') final  String frequency;
@override final  int members;
@override final  String startDate;
@override@JsonKey(defaultValue: <int>[]) final  List<int> paidCycles;
@override final  Map<String, String>? paidAt;
@override final  int? payoutCycle;
@override@JsonKey() final  bool payoutReceived;
@override@JsonKey(defaultValue: '#D99B26') final  String color;

/// Create a copy of Equb
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EqubCopyWith<_Equb> get copyWith => __$EqubCopyWithImpl<_Equb>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EqubToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Equb&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.members, members) || other.members == members)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&const DeepCollectionEquality().equals(other.paidCycles, paidCycles)&&const DeepCollectionEquality().equals(other.paidAt, paidAt)&&(identical(other.payoutCycle, payoutCycle) || other.payoutCycle == payoutCycle)&&(identical(other.payoutReceived, payoutReceived) || other.payoutReceived == payoutReceived)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,amount,frequency,members,startDate,const DeepCollectionEquality().hash(paidCycles),const DeepCollectionEquality().hash(paidAt),payoutCycle,payoutReceived,color);
}

@override
String toString() {
    return 'Equb(id: $id, name: $name, amount: $amount, frequency: $frequency, members: $members, startDate: $startDate, paidCycles: $paidCycles, paidAt: $paidAt, payoutCycle: $payoutCycle, payoutReceived: $payoutReceived, color: $color)';
}


}

/// @nodoc
abstract mixin class _$EqubCopyWith<$Res> implements $EqubCopyWith<$Res> {
  factory _$EqubCopyWith(_Equb value, $Res Function(_Equb) _then) = __$EqubCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double amount,@JsonKey(defaultValue: 'weekly') String frequency, int members, String startDate,@JsonKey(defaultValue: <int>[]) List<int> paidCycles, Map<String, String>? paidAt, int? payoutCycle, bool payoutReceived,@JsonKey(defaultValue: '#D99B26') String color
});




}
/// @nodoc
class __$EqubCopyWithImpl<$Res>
    implements _$EqubCopyWith<$Res> {
  __$EqubCopyWithImpl(this._self, this._then);

  final _Equb _self;
  final $Res Function(_Equb) _then;

/// Create a copy of Equb
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? amount = null,Object? frequency = null,Object? members = null,Object? startDate = null,Object? paidCycles = null,Object? paidAt = freezed,Object? payoutCycle = freezed,Object? payoutReceived = null,Object? color = null,}) {
  return _then(_Equb(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,paidCycles: null == paidCycles ? _self.paidCycles : paidCycles // ignore: cast_nullable_to_non_nullable
as List<int>,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,payoutCycle: freezed == payoutCycle ? _self.payoutCycle : payoutCycle // ignore: cast_nullable_to_non_nullable
as int?,payoutReceived: null == payoutReceived ? _self.payoutReceived : payoutReceived // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$IncomeEvent {

 String get id; String get at; double get amount;@JsonKey(defaultValue: 'weekly') String get freq; double get freeAtStart;
/// Create a copy of IncomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncomeEventCopyWith<IncomeEvent> get copyWith => _$IncomeEventCopyWithImpl<IncomeEvent>(this as IncomeEvent, _$identity);

  /// Serializes this IncomeEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IncomeEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncomeEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.freq, _this.freq) || other.freq == _this.freq)&&(identical(other.freeAtStart, _this.freeAtStart) || other.freeAtStart == _this.freeAtStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IncomeEvent;
  return Object.hash(runtimeType,_this.id,_this.at,_this.amount,_this.freq,_this.freeAtStart);
}

@override
String toString() {
  final _this = this as IncomeEvent;
  return 'IncomeEvent(id: ${_this.id}, at: ${_this.at}, amount: ${_this.amount}, freq: ${_this.freq}, freeAtStart: ${_this.freeAtStart})';
}


}

/// @nodoc
abstract mixin class $IncomeEventCopyWith<$Res>  {
  factory $IncomeEventCopyWith(IncomeEvent value, $Res Function(IncomeEvent) _then) = _$IncomeEventCopyWithImpl;
@useResult
$Res call({
 String id, String at, double amount,@JsonKey(defaultValue: 'weekly') String freq, double freeAtStart
});




}
/// @nodoc
class _$IncomeEventCopyWithImpl<$Res>
    implements $IncomeEventCopyWith<$Res> {
  _$IncomeEventCopyWithImpl(this._self, this._then);

  final IncomeEvent _self;
  final $Res Function(IncomeEvent) _then;

/// Create a copy of IncomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? at = null,Object? amount = null,Object? freq = null,Object? freeAtStart = null,}) {
  return _then(IncomeEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,freq: null == freq ? _self.freq : freq // ignore: cast_nullable_to_non_nullable
as String,freeAtStart: null == freeAtStart ? _self.freeAtStart : freeAtStart // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [IncomeEvent].
extension IncomeEventPatterns on IncomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncomeEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncomeEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncomeEvent value)  $default,){
final _that = this;
switch (_that) {
case _IncomeEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncomeEvent value)?  $default,){
final _that = this;
switch (_that) {
case _IncomeEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String at,  double amount, @JsonKey(defaultValue: 'weekly')  String freq,  double freeAtStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncomeEvent() when $default != null:
return $default(_that.id,_that.at,_that.amount,_that.freq,_that.freeAtStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String at,  double amount, @JsonKey(defaultValue: 'weekly')  String freq,  double freeAtStart)  $default,) {final _that = this;
switch (_that) {
case _IncomeEvent():
return $default(_that.id,_that.at,_that.amount,_that.freq,_that.freeAtStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String at,  double amount, @JsonKey(defaultValue: 'weekly')  String freq,  double freeAtStart)?  $default,) {final _that = this;
switch (_that) {
case _IncomeEvent() when $default != null:
return $default(_that.id,_that.at,_that.amount,_that.freq,_that.freeAtStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IncomeEvent implements IncomeEvent {
  const _IncomeEvent({required this.id, required this.at, required this.amount, @JsonKey(defaultValue: 'weekly') required this.freq, required this.freeAtStart});
  factory _IncomeEvent.fromJson(Map<String, dynamic> json) => _$IncomeEventFromJson(json);

@override final  String id;
@override final  String at;
@override final  double amount;
@override@JsonKey(defaultValue: 'weekly') final  String freq;
@override final  double freeAtStart;

/// Create a copy of IncomeEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncomeEventCopyWith<_IncomeEvent> get copyWith => __$IncomeEventCopyWithImpl<_IncomeEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IncomeEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncomeEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.at, at) || other.at == at)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.freq, freq) || other.freq == freq)&&(identical(other.freeAtStart, freeAtStart) || other.freeAtStart == freeAtStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,at,amount,freq,freeAtStart);
}

@override
String toString() {
    return 'IncomeEvent(id: $id, at: $at, amount: $amount, freq: $freq, freeAtStart: $freeAtStart)';
}


}

/// @nodoc
abstract mixin class _$IncomeEventCopyWith<$Res> implements $IncomeEventCopyWith<$Res> {
  factory _$IncomeEventCopyWith(_IncomeEvent value, $Res Function(_IncomeEvent) _then) = __$IncomeEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String at, double amount,@JsonKey(defaultValue: 'weekly') String freq, double freeAtStart
});




}
/// @nodoc
class __$IncomeEventCopyWithImpl<$Res>
    implements _$IncomeEventCopyWith<$Res> {
  __$IncomeEventCopyWithImpl(this._self, this._then);

  final _IncomeEvent _self;
  final $Res Function(_IncomeEvent) _then;

/// Create a copy of IncomeEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? at = null,Object? amount = null,Object? freq = null,Object? freeAtStart = null,}) {
  return _then(_IncomeEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,freq: null == freq ? _self.freq : freq // ignore: cast_nullable_to_non_nullable
as String,freeAtStart: null == freeAtStart ? _self.freeAtStart : freeAtStart // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$FinanceState {

 List<Account> get accounts; set accounts(List<Account> value); List<Transaction> get transactions; set transactions(List<Transaction> value); List<Goal> get goals; set goals(List<Goal> value); List<Budget> get budgets; set budgets(List<Budget> value); List<Equb> get equbs; set equbs(List<Equb> value); List<IncomeEvent> get incomeEvents; set incomeEvents(List<IncomeEvent> value); List<String> get processedSmsIds; set processedSmsIds(List<String> value); List<String> get skippedSmsIds; set skippedSmsIds(List<String> value); String? get skipSig; set skipSig(String? value); String? get lastSyncDate; set lastSyncDate(String? value); String get theme; set theme(String value); String get incomeFreq; set incomeFreq(String value); int get uiVersion; set uiVersion(int value);
/// Create a copy of FinanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceStateCopyWith<FinanceState> get copyWith => _$FinanceStateCopyWithImpl<FinanceState>(this as FinanceState, _$identity);

  /// Serializes this FinanceState to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  final _this = this as FinanceState;
  return 'FinanceState(accounts: ${_this.accounts}, transactions: ${_this.transactions}, goals: ${_this.goals}, budgets: ${_this.budgets}, equbs: ${_this.equbs}, incomeEvents: ${_this.incomeEvents}, processedSmsIds: ${_this.processedSmsIds}, skippedSmsIds: ${_this.skippedSmsIds}, skipSig: ${_this.skipSig}, lastSyncDate: ${_this.lastSyncDate}, theme: ${_this.theme}, incomeFreq: ${_this.incomeFreq}, uiVersion: ${_this.uiVersion})';
}


}

/// @nodoc
abstract mixin class $FinanceStateCopyWith<$Res>  {
  factory $FinanceStateCopyWith(FinanceState value, $Res Function(FinanceState) _then) = _$FinanceStateCopyWithImpl;
@useResult
$Res call({
 List<Account> accounts, List<Transaction> transactions, List<Goal> goals, List<Budget> budgets, List<Equb> equbs, List<IncomeEvent> incomeEvents, List<String> processedSmsIds, List<String> skippedSmsIds, String? skipSig, String? lastSyncDate, String theme, String incomeFreq, int uiVersion
});




}
/// @nodoc
class _$FinanceStateCopyWithImpl<$Res>
    implements $FinanceStateCopyWith<$Res> {
  _$FinanceStateCopyWithImpl(this._self, this._then);

  final FinanceState _self;
  final $Res Function(FinanceState) _then;

/// Create a copy of FinanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accounts = null,Object? transactions = null,Object? goals = null,Object? budgets = null,Object? equbs = null,Object? incomeEvents = null,Object? processedSmsIds = null,Object? skippedSmsIds = null,Object? skipSig = freezed,Object? lastSyncDate = freezed,Object? theme = null,Object? incomeFreq = null,Object? uiVersion = null,}) {
  return _then(FinanceState(
accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<Transaction>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<Goal>,budgets: null == budgets ? _self.budgets : budgets // ignore: cast_nullable_to_non_nullable
as List<Budget>,equbs: null == equbs ? _self.equbs : equbs // ignore: cast_nullable_to_non_nullable
as List<Equb>,incomeEvents: null == incomeEvents ? _self.incomeEvents : incomeEvents // ignore: cast_nullable_to_non_nullable
as List<IncomeEvent>,processedSmsIds: null == processedSmsIds ? _self.processedSmsIds : processedSmsIds // ignore: cast_nullable_to_non_nullable
as List<String>,skippedSmsIds: null == skippedSmsIds ? _self.skippedSmsIds : skippedSmsIds // ignore: cast_nullable_to_non_nullable
as List<String>,skipSig: freezed == skipSig ? _self.skipSig : skipSig // ignore: cast_nullable_to_non_nullable
as String?,lastSyncDate: freezed == lastSyncDate ? _self.lastSyncDate : lastSyncDate // ignore: cast_nullable_to_non_nullable
as String?,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,incomeFreq: null == incomeFreq ? _self.incomeFreq : incomeFreq // ignore: cast_nullable_to_non_nullable
as String,uiVersion: null == uiVersion ? _self.uiVersion : uiVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceState].
extension FinanceStatePatterns on FinanceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceState value)  $default,){
final _that = this;
switch (_that) {
case _FinanceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceState value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Account> accounts,  List<Transaction> transactions,  List<Goal> goals,  List<Budget> budgets,  List<Equb> equbs,  List<IncomeEvent> incomeEvents,  List<String> processedSmsIds,  List<String> skippedSmsIds,  String? skipSig,  String? lastSyncDate,  String theme,  String incomeFreq,  int uiVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceState() when $default != null:
return $default(_that.accounts,_that.transactions,_that.goals,_that.budgets,_that.equbs,_that.incomeEvents,_that.processedSmsIds,_that.skippedSmsIds,_that.skipSig,_that.lastSyncDate,_that.theme,_that.incomeFreq,_that.uiVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Account> accounts,  List<Transaction> transactions,  List<Goal> goals,  List<Budget> budgets,  List<Equb> equbs,  List<IncomeEvent> incomeEvents,  List<String> processedSmsIds,  List<String> skippedSmsIds,  String? skipSig,  String? lastSyncDate,  String theme,  String incomeFreq,  int uiVersion)  $default,) {final _that = this;
switch (_that) {
case _FinanceState():
return $default(_that.accounts,_that.transactions,_that.goals,_that.budgets,_that.equbs,_that.incomeEvents,_that.processedSmsIds,_that.skippedSmsIds,_that.skipSig,_that.lastSyncDate,_that.theme,_that.incomeFreq,_that.uiVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Account> accounts,  List<Transaction> transactions,  List<Goal> goals,  List<Budget> budgets,  List<Equb> equbs,  List<IncomeEvent> incomeEvents,  List<String> processedSmsIds,  List<String> skippedSmsIds,  String? skipSig,  String? lastSyncDate,  String theme,  String incomeFreq,  int uiVersion)?  $default,) {final _that = this;
switch (_that) {
case _FinanceState() when $default != null:
return $default(_that.accounts,_that.transactions,_that.goals,_that.budgets,_that.equbs,_that.incomeEvents,_that.processedSmsIds,_that.skippedSmsIds,_that.skipSig,_that.lastSyncDate,_that.theme,_that.incomeFreq,_that.uiVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceState implements FinanceState {
   _FinanceState({required this.accounts, required this.transactions, required this.goals, required this.budgets, required this.equbs, this.incomeEvents = const <IncomeEvent>[], this.processedSmsIds = const <String>[], this.skippedSmsIds = const <String>[], this.skipSig, this.lastSyncDate, this.theme = 'light', this.incomeFreq = 'weekly', this.uiVersion = 2});
  factory _FinanceState.fromJson(Map<String, dynamic> json) => _$FinanceStateFromJson(json);

@override  List<Account> accounts;
@override  List<Transaction> transactions;
@override  List<Goal> goals;
@override  List<Budget> budgets;
@override  List<Equb> equbs;
@override@JsonKey()  List<IncomeEvent> incomeEvents;
@override@JsonKey()  List<String> processedSmsIds;
@override@JsonKey()  List<String> skippedSmsIds;
@override  String? skipSig;
@override  String? lastSyncDate;
@override@JsonKey()  String theme;
@override@JsonKey()  String incomeFreq;
@override@JsonKey()  int uiVersion;

/// Create a copy of FinanceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceStateCopyWith<_FinanceState> get copyWith => __$FinanceStateCopyWithImpl<_FinanceState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceStateToJson(this, );
}



@override
String toString() {
    return 'FinanceState(accounts: $accounts, transactions: $transactions, goals: $goals, budgets: $budgets, equbs: $equbs, incomeEvents: $incomeEvents, processedSmsIds: $processedSmsIds, skippedSmsIds: $skippedSmsIds, skipSig: $skipSig, lastSyncDate: $lastSyncDate, theme: $theme, incomeFreq: $incomeFreq, uiVersion: $uiVersion)';
}


}

/// @nodoc
abstract mixin class _$FinanceStateCopyWith<$Res> implements $FinanceStateCopyWith<$Res> {
  factory _$FinanceStateCopyWith(_FinanceState value, $Res Function(_FinanceState) _then) = __$FinanceStateCopyWithImpl;
@override @useResult
$Res call({
 List<Account> accounts, List<Transaction> transactions, List<Goal> goals, List<Budget> budgets, List<Equb> equbs, List<IncomeEvent> incomeEvents, List<String> processedSmsIds, List<String> skippedSmsIds, String? skipSig, String? lastSyncDate, String theme, String incomeFreq, int uiVersion
});




}
/// @nodoc
class __$FinanceStateCopyWithImpl<$Res>
    implements _$FinanceStateCopyWith<$Res> {
  __$FinanceStateCopyWithImpl(this._self, this._then);

  final _FinanceState _self;
  final $Res Function(_FinanceState) _then;

/// Create a copy of FinanceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accounts = null,Object? transactions = null,Object? goals = null,Object? budgets = null,Object? equbs = null,Object? incomeEvents = null,Object? processedSmsIds = null,Object? skippedSmsIds = null,Object? skipSig = freezed,Object? lastSyncDate = freezed,Object? theme = null,Object? incomeFreq = null,Object? uiVersion = null,}) {
  return _then(_FinanceState(
accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<Transaction>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<Goal>,budgets: null == budgets ? _self.budgets : budgets // ignore: cast_nullable_to_non_nullable
as List<Budget>,equbs: null == equbs ? _self.equbs : equbs // ignore: cast_nullable_to_non_nullable
as List<Equb>,incomeEvents: null == incomeEvents ? _self.incomeEvents : incomeEvents // ignore: cast_nullable_to_non_nullable
as List<IncomeEvent>,processedSmsIds: null == processedSmsIds ? _self.processedSmsIds : processedSmsIds // ignore: cast_nullable_to_non_nullable
as List<String>,skippedSmsIds: null == skippedSmsIds ? _self.skippedSmsIds : skippedSmsIds // ignore: cast_nullable_to_non_nullable
as List<String>,skipSig: freezed == skipSig ? _self.skipSig : skipSig // ignore: cast_nullable_to_non_nullable
as String?,lastSyncDate: freezed == lastSyncDate ? _self.lastSyncDate : lastSyncDate // ignore: cast_nullable_to_non_nullable
as String?,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,incomeFreq: null == incomeFreq ? _self.incomeFreq : incomeFreq // ignore: cast_nullable_to_non_nullable
as String,uiVersion: null == uiVersion ? _self.uiVersion : uiVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
