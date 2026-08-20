// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presence_circle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PresenceCircle {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'name') String get name;@JsonKey(name: 'visibility') String get visibility;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'member_count') int get memberCount;
/// Create a copy of PresenceCircle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresenceCircleCopyWith<PresenceCircle> get copyWith => _$PresenceCircleCopyWithImpl<PresenceCircle>(this as PresenceCircle, _$identity);

  /// Serializes this PresenceCircle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresenceCircle&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,name,visibility,createdAt,memberCount);

@override
String toString() {
  return 'PresenceCircle(id: $id, userId: $userId, name: $name, visibility: $visibility, createdAt: $createdAt, memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class $PresenceCircleCopyWith<$Res>  {
  factory $PresenceCircleCopyWith(PresenceCircle value, $Res Function(PresenceCircle) _then) = _$PresenceCircleCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'name') String name,@JsonKey(name: 'visibility') String visibility,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'member_count') int memberCount
});




}
/// @nodoc
class _$PresenceCircleCopyWithImpl<$Res>
    implements $PresenceCircleCopyWith<$Res> {
  _$PresenceCircleCopyWithImpl(this._self, this._then);

  final PresenceCircle _self;
  final $Res Function(PresenceCircle) _then;

/// Create a copy of PresenceCircle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? name = null,Object? visibility = null,Object? createdAt = null,Object? memberCount = null,}) {
  return _then(PresenceCircle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PresenceCircle].
extension PresenceCirclePatterns on PresenceCircle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PresenceCircle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PresenceCircle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PresenceCircle value)  $default,){
final _that = this;
switch (_that) {
case _PresenceCircle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PresenceCircle value)?  $default,){
final _that = this;
switch (_that) {
case _PresenceCircle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'name')  String name, @JsonKey(name: 'visibility')  String visibility, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'member_count')  int memberCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PresenceCircle() when $default != null:
return $default(_that.id,_that.userId,_that.name,_that.visibility,_that.createdAt,_that.memberCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'name')  String name, @JsonKey(name: 'visibility')  String visibility, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'member_count')  int memberCount)  $default,) {final _that = this;
switch (_that) {
case _PresenceCircle():
return $default(_that.id,_that.userId,_that.name,_that.visibility,_that.createdAt,_that.memberCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'name')  String name, @JsonKey(name: 'visibility')  String visibility, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'member_count')  int memberCount)?  $default,) {final _that = this;
switch (_that) {
case _PresenceCircle() when $default != null:
return $default(_that.id,_that.userId,_that.name,_that.visibility,_that.createdAt,_that.memberCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PresenceCircle implements PresenceCircle {
  const _PresenceCircle({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'name') required this.name, @JsonKey(name: 'visibility') this.visibility = 'limited', @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'member_count') this.memberCount = 0});
  factory _PresenceCircle.fromJson(Map<String, dynamic> json) => _$PresenceCircleFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'visibility') final  String visibility;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'member_count') final  int memberCount;

/// Create a copy of PresenceCircle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PresenceCircleCopyWith<_PresenceCircle> get copyWith => __$PresenceCircleCopyWithImpl<_PresenceCircle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PresenceCircleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PresenceCircle&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,name,visibility,createdAt,memberCount);

@override
String toString() {
  return 'PresenceCircle(id: $id, userId: $userId, name: $name, visibility: $visibility, createdAt: $createdAt, memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class _$PresenceCircleCopyWith<$Res> implements $PresenceCircleCopyWith<$Res> {
  factory _$PresenceCircleCopyWith(_PresenceCircle value, $Res Function(_PresenceCircle) _then) = __$PresenceCircleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'name') String name,@JsonKey(name: 'visibility') String visibility,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'member_count') int memberCount
});




}
/// @nodoc
class __$PresenceCircleCopyWithImpl<$Res>
    implements _$PresenceCircleCopyWith<$Res> {
  __$PresenceCircleCopyWithImpl(this._self, this._then);

  final _PresenceCircle _self;
  final $Res Function(_PresenceCircle) _then;

/// Create a copy of PresenceCircle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? name = null,Object? visibility = null,Object? createdAt = null,Object? memberCount = null,}) {
  return _then(_PresenceCircle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
