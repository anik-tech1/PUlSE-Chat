// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Conversation {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'type') String get type;@JsonKey(name: 'name') String? get name;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'created_by') String get createdBy;@JsonKey(name: 'last_message_text') String? get lastMessageText;@JsonKey(name: 'last_message_at') DateTime? get lastMessageAt;@JsonKey(name: 'message_seq_counter') int get messageSeqCounter;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'unread_count') int get unreadCount;
/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationCopyWith<Conversation> get copyWith => _$ConversationCopyWithImpl<Conversation>(this as Conversation, _$identity);

  /// Serializes this Conversation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Conversation&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.lastMessageText, lastMessageText) || other.lastMessageText == lastMessageText)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.messageSeqCounter, messageSeqCounter) || other.messageSeqCounter == messageSeqCounter)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,name,avatarUrl,createdBy,lastMessageText,lastMessageAt,messageSeqCounter,createdAt,updatedAt,unreadCount);

@override
String toString() {
  return 'Conversation(id: $id, type: $type, name: $name, avatarUrl: $avatarUrl, createdBy: $createdBy, lastMessageText: $lastMessageText, lastMessageAt: $lastMessageAt, messageSeqCounter: $messageSeqCounter, createdAt: $createdAt, updatedAt: $updatedAt, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class $ConversationCopyWith<$Res>  {
  factory $ConversationCopyWith(Conversation value, $Res Function(Conversation) _then) = _$ConversationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'type') String type,@JsonKey(name: 'name') String? name,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'created_by') String createdBy,@JsonKey(name: 'last_message_text') String? lastMessageText,@JsonKey(name: 'last_message_at') DateTime? lastMessageAt,@JsonKey(name: 'message_seq_counter') int messageSeqCounter,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'unread_count') int unreadCount
});




}
/// @nodoc
class _$ConversationCopyWithImpl<$Res>
    implements $ConversationCopyWith<$Res> {
  _$ConversationCopyWithImpl(this._self, this._then);

  final Conversation _self;
  final $Res Function(Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? name = freezed,Object? avatarUrl = freezed,Object? createdBy = null,Object? lastMessageText = freezed,Object? lastMessageAt = freezed,Object? messageSeqCounter = null,Object? createdAt = null,Object? updatedAt = null,Object? unreadCount = null,}) {
  return _then(Conversation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,lastMessageText: freezed == lastMessageText ? _self.lastMessageText : lastMessageText // ignore: cast_nullable_to_non_nullable
as String?,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as DateTime?,messageSeqCounter: null == messageSeqCounter ? _self.messageSeqCounter : messageSeqCounter // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Conversation].
extension ConversationPatterns on Conversation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Conversation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Conversation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Conversation value)  $default,){
final _that = this;
switch (_that) {
case _Conversation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Conversation value)?  $default,){
final _that = this;
switch (_that) {
case _Conversation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'type')  String type, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'created_by')  String createdBy, @JsonKey(name: 'last_message_text')  String? lastMessageText, @JsonKey(name: 'last_message_at')  DateTime? lastMessageAt, @JsonKey(name: 'message_seq_counter')  int messageSeqCounter, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'unread_count')  int unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Conversation() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.avatarUrl,_that.createdBy,_that.lastMessageText,_that.lastMessageAt,_that.messageSeqCounter,_that.createdAt,_that.updatedAt,_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'type')  String type, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'created_by')  String createdBy, @JsonKey(name: 'last_message_text')  String? lastMessageText, @JsonKey(name: 'last_message_at')  DateTime? lastMessageAt, @JsonKey(name: 'message_seq_counter')  int messageSeqCounter, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'unread_count')  int unreadCount)  $default,) {final _that = this;
switch (_that) {
case _Conversation():
return $default(_that.id,_that.type,_that.name,_that.avatarUrl,_that.createdBy,_that.lastMessageText,_that.lastMessageAt,_that.messageSeqCounter,_that.createdAt,_that.updatedAt,_that.unreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'type')  String type, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'created_by')  String createdBy, @JsonKey(name: 'last_message_text')  String? lastMessageText, @JsonKey(name: 'last_message_at')  DateTime? lastMessageAt, @JsonKey(name: 'message_seq_counter')  int messageSeqCounter, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'unread_count')  int unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _Conversation() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.avatarUrl,_that.createdBy,_that.lastMessageText,_that.lastMessageAt,_that.messageSeqCounter,_that.createdAt,_that.updatedAt,_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Conversation implements Conversation {
  const _Conversation({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'type') required this.type, @JsonKey(name: 'name') this.name, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'created_by') required this.createdBy, @JsonKey(name: 'last_message_text') this.lastMessageText, @JsonKey(name: 'last_message_at') this.lastMessageAt, @JsonKey(name: 'message_seq_counter') this.messageSeqCounter = 0, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'unread_count') this.unreadCount = 0});
  factory _Conversation.fromJson(Map<String, dynamic> json) => _$ConversationFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'type') final  String type;
@override@JsonKey(name: 'name') final  String? name;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'created_by') final  String createdBy;
@override@JsonKey(name: 'last_message_text') final  String? lastMessageText;
@override@JsonKey(name: 'last_message_at') final  DateTime? lastMessageAt;
@override@JsonKey(name: 'message_seq_counter') final  int messageSeqCounter;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'unread_count') final  int unreadCount;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationCopyWith<_Conversation> get copyWith => __$ConversationCopyWithImpl<_Conversation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Conversation&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.lastMessageText, lastMessageText) || other.lastMessageText == lastMessageText)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.messageSeqCounter, messageSeqCounter) || other.messageSeqCounter == messageSeqCounter)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,name,avatarUrl,createdBy,lastMessageText,lastMessageAt,messageSeqCounter,createdAt,updatedAt,unreadCount);

@override
String toString() {
  return 'Conversation(id: $id, type: $type, name: $name, avatarUrl: $avatarUrl, createdBy: $createdBy, lastMessageText: $lastMessageText, lastMessageAt: $lastMessageAt, messageSeqCounter: $messageSeqCounter, createdAt: $createdAt, updatedAt: $updatedAt, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$ConversationCopyWith<$Res> implements $ConversationCopyWith<$Res> {
  factory _$ConversationCopyWith(_Conversation value, $Res Function(_Conversation) _then) = __$ConversationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'type') String type,@JsonKey(name: 'name') String? name,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'created_by') String createdBy,@JsonKey(name: 'last_message_text') String? lastMessageText,@JsonKey(name: 'last_message_at') DateTime? lastMessageAt,@JsonKey(name: 'message_seq_counter') int messageSeqCounter,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'unread_count') int unreadCount
});




}
/// @nodoc
class __$ConversationCopyWithImpl<$Res>
    implements _$ConversationCopyWith<$Res> {
  __$ConversationCopyWithImpl(this._self, this._then);

  final _Conversation _self;
  final $Res Function(_Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? name = freezed,Object? avatarUrl = freezed,Object? createdBy = null,Object? lastMessageText = freezed,Object? lastMessageAt = freezed,Object? messageSeqCounter = null,Object? createdAt = null,Object? updatedAt = null,Object? unreadCount = null,}) {
  return _then(_Conversation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,lastMessageText: freezed == lastMessageText ? _self.lastMessageText : lastMessageText // ignore: cast_nullable_to_non_nullable
as String?,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as DateTime?,messageSeqCounter: null == messageSeqCounter ? _self.messageSeqCounter : messageSeqCounter // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
