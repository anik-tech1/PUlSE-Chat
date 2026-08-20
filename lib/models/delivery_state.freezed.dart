// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivery_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeliveryState {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'message_id') String get messageId;@JsonKey(name: 'recipient_id') String get recipientId;@JsonKey(name: 'status') String get status;@JsonKey(name: 'sent_at') DateTime? get sentAt;@JsonKey(name: 'delivered_at') DateTime? get deliveredAt;@JsonKey(name: 'read_at') DateTime? get readAt;
/// Create a copy of DeliveryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeliveryStateCopyWith<DeliveryState> get copyWith => _$DeliveryStateCopyWithImpl<DeliveryState>(this as DeliveryState, _$identity);

  /// Serializes this DeliveryState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeliveryState&&(identical(other.id, id) || other.id == id)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.status, status) || other.status == status)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.readAt, readAt) || other.readAt == readAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,messageId,recipientId,status,sentAt,deliveredAt,readAt);

@override
String toString() {
  return 'DeliveryState(id: $id, messageId: $messageId, recipientId: $recipientId, status: $status, sentAt: $sentAt, deliveredAt: $deliveredAt, readAt: $readAt)';
}


}

/// @nodoc
abstract mixin class $DeliveryStateCopyWith<$Res>  {
  factory $DeliveryStateCopyWith(DeliveryState value, $Res Function(DeliveryState) _then) = _$DeliveryStateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'message_id') String messageId,@JsonKey(name: 'recipient_id') String recipientId,@JsonKey(name: 'status') String status,@JsonKey(name: 'sent_at') DateTime? sentAt,@JsonKey(name: 'delivered_at') DateTime? deliveredAt,@JsonKey(name: 'read_at') DateTime? readAt
});




}
/// @nodoc
class _$DeliveryStateCopyWithImpl<$Res>
    implements $DeliveryStateCopyWith<$Res> {
  _$DeliveryStateCopyWithImpl(this._self, this._then);

  final DeliveryState _self;
  final $Res Function(DeliveryState) _then;

/// Create a copy of DeliveryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? messageId = null,Object? recipientId = null,Object? status = null,Object? sentAt = freezed,Object? deliveredAt = freezed,Object? readAt = freezed,}) {
  return _then(DeliveryState(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeliveryState].
extension DeliveryStatePatterns on DeliveryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeliveryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeliveryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeliveryState value)  $default,){
final _that = this;
switch (_that) {
case _DeliveryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeliveryState value)?  $default,){
final _that = this;
switch (_that) {
case _DeliveryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'message_id')  String messageId, @JsonKey(name: 'recipient_id')  String recipientId, @JsonKey(name: 'status')  String status, @JsonKey(name: 'sent_at')  DateTime? sentAt, @JsonKey(name: 'delivered_at')  DateTime? deliveredAt, @JsonKey(name: 'read_at')  DateTime? readAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeliveryState() when $default != null:
return $default(_that.id,_that.messageId,_that.recipientId,_that.status,_that.sentAt,_that.deliveredAt,_that.readAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'message_id')  String messageId, @JsonKey(name: 'recipient_id')  String recipientId, @JsonKey(name: 'status')  String status, @JsonKey(name: 'sent_at')  DateTime? sentAt, @JsonKey(name: 'delivered_at')  DateTime? deliveredAt, @JsonKey(name: 'read_at')  DateTime? readAt)  $default,) {final _that = this;
switch (_that) {
case _DeliveryState():
return $default(_that.id,_that.messageId,_that.recipientId,_that.status,_that.sentAt,_that.deliveredAt,_that.readAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'message_id')  String messageId, @JsonKey(name: 'recipient_id')  String recipientId, @JsonKey(name: 'status')  String status, @JsonKey(name: 'sent_at')  DateTime? sentAt, @JsonKey(name: 'delivered_at')  DateTime? deliveredAt, @JsonKey(name: 'read_at')  DateTime? readAt)?  $default,) {final _that = this;
switch (_that) {
case _DeliveryState() when $default != null:
return $default(_that.id,_that.messageId,_that.recipientId,_that.status,_that.sentAt,_that.deliveredAt,_that.readAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeliveryState implements DeliveryState {
  const _DeliveryState({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'message_id') required this.messageId, @JsonKey(name: 'recipient_id') required this.recipientId, @JsonKey(name: 'status') this.status = 'pending', @JsonKey(name: 'sent_at') this.sentAt, @JsonKey(name: 'delivered_at') this.deliveredAt, @JsonKey(name: 'read_at') this.readAt});
  factory _DeliveryState.fromJson(Map<String, dynamic> json) => _$DeliveryStateFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'message_id') final  String messageId;
@override@JsonKey(name: 'recipient_id') final  String recipientId;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'sent_at') final  DateTime? sentAt;
@override@JsonKey(name: 'delivered_at') final  DateTime? deliveredAt;
@override@JsonKey(name: 'read_at') final  DateTime? readAt;

/// Create a copy of DeliveryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeliveryStateCopyWith<_DeliveryState> get copyWith => __$DeliveryStateCopyWithImpl<_DeliveryState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeliveryStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeliveryState&&(identical(other.id, id) || other.id == id)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.status, status) || other.status == status)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.readAt, readAt) || other.readAt == readAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,messageId,recipientId,status,sentAt,deliveredAt,readAt);

@override
String toString() {
  return 'DeliveryState(id: $id, messageId: $messageId, recipientId: $recipientId, status: $status, sentAt: $sentAt, deliveredAt: $deliveredAt, readAt: $readAt)';
}


}

/// @nodoc
abstract mixin class _$DeliveryStateCopyWith<$Res> implements $DeliveryStateCopyWith<$Res> {
  factory _$DeliveryStateCopyWith(_DeliveryState value, $Res Function(_DeliveryState) _then) = __$DeliveryStateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'message_id') String messageId,@JsonKey(name: 'recipient_id') String recipientId,@JsonKey(name: 'status') String status,@JsonKey(name: 'sent_at') DateTime? sentAt,@JsonKey(name: 'delivered_at') DateTime? deliveredAt,@JsonKey(name: 'read_at') DateTime? readAt
});




}
/// @nodoc
class __$DeliveryStateCopyWithImpl<$Res>
    implements _$DeliveryStateCopyWith<$Res> {
  __$DeliveryStateCopyWithImpl(this._self, this._then);

  final _DeliveryState _self;
  final $Res Function(_DeliveryState) _then;

/// Create a copy of DeliveryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? messageId = null,Object? recipientId = null,Object? status = null,Object? sentAt = freezed,Object? deliveredAt = freezed,Object? readAt = freezed,}) {
  return _then(_DeliveryState(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
