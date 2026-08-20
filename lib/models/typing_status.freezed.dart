// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'typing_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TypingStatus {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'conversation_id') String get conversationId;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'is_typing') bool get isTyping;@JsonKey(name: 'expires_at') DateTime get expiresAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of TypingStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypingStatusCopyWith<TypingStatus> get copyWith => _$TypingStatusCopyWithImpl<TypingStatus>(this as TypingStatus, _$identity);

  /// Serializes this TypingStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TypingStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isTyping, isTyping) || other.isTyping == isTyping)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,conversationId,userId,isTyping,expiresAt,updatedAt);

@override
String toString() {
  return 'TypingStatus(id: $id, conversationId: $conversationId, userId: $userId, isTyping: $isTyping, expiresAt: $expiresAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $TypingStatusCopyWith<$Res>  {
  factory $TypingStatusCopyWith(TypingStatus value, $Res Function(TypingStatus) _then) = _$TypingStatusCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'conversation_id') String conversationId,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'is_typing') bool isTyping,@JsonKey(name: 'expires_at') DateTime expiresAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$TypingStatusCopyWithImpl<$Res>
    implements $TypingStatusCopyWith<$Res> {
  _$TypingStatusCopyWithImpl(this._self, this._then);

  final TypingStatus _self;
  final $Res Function(TypingStatus) _then;

/// Create a copy of TypingStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? conversationId = null,Object? userId = null,Object? isTyping = null,Object? expiresAt = null,Object? updatedAt = null,}) {
  return _then(TypingStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,isTyping: null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TypingStatus].
extension TypingStatusPatterns on TypingStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TypingStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TypingStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TypingStatus value)  $default,){
final _that = this;
switch (_that) {
case _TypingStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TypingStatus value)?  $default,){
final _that = this;
switch (_that) {
case _TypingStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'conversation_id')  String conversationId, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'is_typing')  bool isTyping, @JsonKey(name: 'expires_at')  DateTime expiresAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TypingStatus() when $default != null:
return $default(_that.id,_that.conversationId,_that.userId,_that.isTyping,_that.expiresAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'conversation_id')  String conversationId, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'is_typing')  bool isTyping, @JsonKey(name: 'expires_at')  DateTime expiresAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TypingStatus():
return $default(_that.id,_that.conversationId,_that.userId,_that.isTyping,_that.expiresAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'conversation_id')  String conversationId, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'is_typing')  bool isTyping, @JsonKey(name: 'expires_at')  DateTime expiresAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TypingStatus() when $default != null:
return $default(_that.id,_that.conversationId,_that.userId,_that.isTyping,_that.expiresAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TypingStatus implements TypingStatus {
  const _TypingStatus({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'conversation_id') required this.conversationId, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'is_typing') this.isTyping = false, @JsonKey(name: 'expires_at') required this.expiresAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _TypingStatus.fromJson(Map<String, dynamic> json) => _$TypingStatusFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'conversation_id') final  String conversationId;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'is_typing') final  bool isTyping;
@override@JsonKey(name: 'expires_at') final  DateTime expiresAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of TypingStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TypingStatusCopyWith<_TypingStatus> get copyWith => __$TypingStatusCopyWithImpl<_TypingStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TypingStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TypingStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isTyping, isTyping) || other.isTyping == isTyping)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,conversationId,userId,isTyping,expiresAt,updatedAt);

@override
String toString() {
  return 'TypingStatus(id: $id, conversationId: $conversationId, userId: $userId, isTyping: $isTyping, expiresAt: $expiresAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TypingStatusCopyWith<$Res> implements $TypingStatusCopyWith<$Res> {
  factory _$TypingStatusCopyWith(_TypingStatus value, $Res Function(_TypingStatus) _then) = __$TypingStatusCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'conversation_id') String conversationId,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'is_typing') bool isTyping,@JsonKey(name: 'expires_at') DateTime expiresAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$TypingStatusCopyWithImpl<$Res>
    implements _$TypingStatusCopyWith<$Res> {
  __$TypingStatusCopyWithImpl(this._self, this._then);

  final _TypingStatus _self;
  final $Res Function(_TypingStatus) _then;

/// Create a copy of TypingStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? conversationId = null,Object? userId = null,Object? isTyping = null,Object? expiresAt = null,Object? updatedAt = null,}) {
  return _then(_TypingStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,isTyping: null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
