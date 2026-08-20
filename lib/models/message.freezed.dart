// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Message {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'conversation_id') String get conversationId;@JsonKey(name: 'sender_id') String get senderId;@JsonKey(name: 'content') String get content;@JsonKey(name: 'content_type') String get contentType;@JsonKey(name: 'reply_to') String? get replyTo;@JsonKey(name: 'sequence_number') int get sequenceNumber;@JsonKey(name: 'client_timestamp') DateTime get clientTimestamp;@JsonKey(name: 'server_timestamp') DateTime? get serverTimestamp;@JsonKey(name: 'edited_at') DateTime? get editedAt;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'reactions') String get reactions;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'is_me') bool get isMe;
/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageCopyWith<Message> get copyWith => _$MessageCopyWithImpl<Message>(this as Message, _$identity);

  /// Serializes this Message to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Message&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.content, content) || other.content == content)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.replyTo, replyTo) || other.replyTo == replyTo)&&(identical(other.sequenceNumber, sequenceNumber) || other.sequenceNumber == sequenceNumber)&&(identical(other.clientTimestamp, clientTimestamp) || other.clientTimestamp == clientTimestamp)&&(identical(other.serverTimestamp, serverTimestamp) || other.serverTimestamp == serverTimestamp)&&(identical(other.editedAt, editedAt) || other.editedAt == editedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.reactions, reactions) || other.reactions == reactions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMe, isMe) || other.isMe == isMe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,conversationId,senderId,content,contentType,replyTo,sequenceNumber,clientTimestamp,serverTimestamp,editedAt,deletedAt,reactions,createdAt,isMe);

@override
String toString() {
  return 'Message(id: $id, conversationId: $conversationId, senderId: $senderId, content: $content, contentType: $contentType, replyTo: $replyTo, sequenceNumber: $sequenceNumber, clientTimestamp: $clientTimestamp, serverTimestamp: $serverTimestamp, editedAt: $editedAt, deletedAt: $deletedAt, reactions: $reactions, createdAt: $createdAt, isMe: $isMe)';
}


}

/// @nodoc
abstract mixin class $MessageCopyWith<$Res>  {
  factory $MessageCopyWith(Message value, $Res Function(Message) _then) = _$MessageCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'conversation_id') String conversationId,@JsonKey(name: 'sender_id') String senderId,@JsonKey(name: 'content') String content,@JsonKey(name: 'content_type') String contentType,@JsonKey(name: 'reply_to') String? replyTo,@JsonKey(name: 'sequence_number') int sequenceNumber,@JsonKey(name: 'client_timestamp') DateTime clientTimestamp,@JsonKey(name: 'server_timestamp') DateTime? serverTimestamp,@JsonKey(name: 'edited_at') DateTime? editedAt,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'reactions') String reactions,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'is_me') bool isMe
});




}
/// @nodoc
class _$MessageCopyWithImpl<$Res>
    implements $MessageCopyWith<$Res> {
  _$MessageCopyWithImpl(this._self, this._then);

  final Message _self;
  final $Res Function(Message) _then;

/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? conversationId = null,Object? senderId = null,Object? content = null,Object? contentType = null,Object? replyTo = freezed,Object? sequenceNumber = null,Object? clientTimestamp = null,Object? serverTimestamp = freezed,Object? editedAt = freezed,Object? deletedAt = freezed,Object? reactions = null,Object? createdAt = null,Object? isMe = null,}) {
  return _then(Message(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,replyTo: freezed == replyTo ? _self.replyTo : replyTo // ignore: cast_nullable_to_non_nullable
as String?,sequenceNumber: null == sequenceNumber ? _self.sequenceNumber : sequenceNumber // ignore: cast_nullable_to_non_nullable
as int,clientTimestamp: null == clientTimestamp ? _self.clientTimestamp : clientTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime,serverTimestamp: freezed == serverTimestamp ? _self.serverTimestamp : serverTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Message].
extension MessagePatterns on Message {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Message value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Message() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Message value)  $default,){
final _that = this;
switch (_that) {
case _Message():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Message value)?  $default,){
final _that = this;
switch (_that) {
case _Message() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'conversation_id')  String conversationId, @JsonKey(name: 'sender_id')  String senderId, @JsonKey(name: 'content')  String content, @JsonKey(name: 'content_type')  String contentType, @JsonKey(name: 'reply_to')  String? replyTo, @JsonKey(name: 'sequence_number')  int sequenceNumber, @JsonKey(name: 'client_timestamp')  DateTime clientTimestamp, @JsonKey(name: 'server_timestamp')  DateTime? serverTimestamp, @JsonKey(name: 'edited_at')  DateTime? editedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'reactions')  String reactions, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_me')  bool isMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Message() when $default != null:
return $default(_that.id,_that.conversationId,_that.senderId,_that.content,_that.contentType,_that.replyTo,_that.sequenceNumber,_that.clientTimestamp,_that.serverTimestamp,_that.editedAt,_that.deletedAt,_that.reactions,_that.createdAt,_that.isMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'conversation_id')  String conversationId, @JsonKey(name: 'sender_id')  String senderId, @JsonKey(name: 'content')  String content, @JsonKey(name: 'content_type')  String contentType, @JsonKey(name: 'reply_to')  String? replyTo, @JsonKey(name: 'sequence_number')  int sequenceNumber, @JsonKey(name: 'client_timestamp')  DateTime clientTimestamp, @JsonKey(name: 'server_timestamp')  DateTime? serverTimestamp, @JsonKey(name: 'edited_at')  DateTime? editedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'reactions')  String reactions, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_me')  bool isMe)  $default,) {final _that = this;
switch (_that) {
case _Message():
return $default(_that.id,_that.conversationId,_that.senderId,_that.content,_that.contentType,_that.replyTo,_that.sequenceNumber,_that.clientTimestamp,_that.serverTimestamp,_that.editedAt,_that.deletedAt,_that.reactions,_that.createdAt,_that.isMe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'conversation_id')  String conversationId, @JsonKey(name: 'sender_id')  String senderId, @JsonKey(name: 'content')  String content, @JsonKey(name: 'content_type')  String contentType, @JsonKey(name: 'reply_to')  String? replyTo, @JsonKey(name: 'sequence_number')  int sequenceNumber, @JsonKey(name: 'client_timestamp')  DateTime clientTimestamp, @JsonKey(name: 'server_timestamp')  DateTime? serverTimestamp, @JsonKey(name: 'edited_at')  DateTime? editedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'reactions')  String reactions, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_me')  bool isMe)?  $default,) {final _that = this;
switch (_that) {
case _Message() when $default != null:
return $default(_that.id,_that.conversationId,_that.senderId,_that.content,_that.contentType,_that.replyTo,_that.sequenceNumber,_that.clientTimestamp,_that.serverTimestamp,_that.editedAt,_that.deletedAt,_that.reactions,_that.createdAt,_that.isMe);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Message implements Message {
  const _Message({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'conversation_id') required this.conversationId, @JsonKey(name: 'sender_id') required this.senderId, @JsonKey(name: 'content') required this.content, @JsonKey(name: 'content_type') this.contentType = 'text', @JsonKey(name: 'reply_to') this.replyTo, @JsonKey(name: 'sequence_number') required this.sequenceNumber, @JsonKey(name: 'client_timestamp') required this.clientTimestamp, @JsonKey(name: 'server_timestamp') this.serverTimestamp, @JsonKey(name: 'edited_at') this.editedAt, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'reactions') this.reactions = '{}', @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'is_me') this.isMe = false});
  factory _Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'conversation_id') final  String conversationId;
@override@JsonKey(name: 'sender_id') final  String senderId;
@override@JsonKey(name: 'content') final  String content;
@override@JsonKey(name: 'content_type') final  String contentType;
@override@JsonKey(name: 'reply_to') final  String? replyTo;
@override@JsonKey(name: 'sequence_number') final  int sequenceNumber;
@override@JsonKey(name: 'client_timestamp') final  DateTime clientTimestamp;
@override@JsonKey(name: 'server_timestamp') final  DateTime? serverTimestamp;
@override@JsonKey(name: 'edited_at') final  DateTime? editedAt;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'reactions') final  String reactions;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'is_me') final  bool isMe;

/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageCopyWith<_Message> get copyWith => __$MessageCopyWithImpl<_Message>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Message&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.content, content) || other.content == content)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.replyTo, replyTo) || other.replyTo == replyTo)&&(identical(other.sequenceNumber, sequenceNumber) || other.sequenceNumber == sequenceNumber)&&(identical(other.clientTimestamp, clientTimestamp) || other.clientTimestamp == clientTimestamp)&&(identical(other.serverTimestamp, serverTimestamp) || other.serverTimestamp == serverTimestamp)&&(identical(other.editedAt, editedAt) || other.editedAt == editedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.reactions, reactions) || other.reactions == reactions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMe, isMe) || other.isMe == isMe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,conversationId,senderId,content,contentType,replyTo,sequenceNumber,clientTimestamp,serverTimestamp,editedAt,deletedAt,reactions,createdAt,isMe);

@override
String toString() {
  return 'Message(id: $id, conversationId: $conversationId, senderId: $senderId, content: $content, contentType: $contentType, replyTo: $replyTo, sequenceNumber: $sequenceNumber, clientTimestamp: $clientTimestamp, serverTimestamp: $serverTimestamp, editedAt: $editedAt, deletedAt: $deletedAt, reactions: $reactions, createdAt: $createdAt, isMe: $isMe)';
}


}

/// @nodoc
abstract mixin class _$MessageCopyWith<$Res> implements $MessageCopyWith<$Res> {
  factory _$MessageCopyWith(_Message value, $Res Function(_Message) _then) = __$MessageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'conversation_id') String conversationId,@JsonKey(name: 'sender_id') String senderId,@JsonKey(name: 'content') String content,@JsonKey(name: 'content_type') String contentType,@JsonKey(name: 'reply_to') String? replyTo,@JsonKey(name: 'sequence_number') int sequenceNumber,@JsonKey(name: 'client_timestamp') DateTime clientTimestamp,@JsonKey(name: 'server_timestamp') DateTime? serverTimestamp,@JsonKey(name: 'edited_at') DateTime? editedAt,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'reactions') String reactions,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'is_me') bool isMe
});




}
/// @nodoc
class __$MessageCopyWithImpl<$Res>
    implements _$MessageCopyWith<$Res> {
  __$MessageCopyWithImpl(this._self, this._then);

  final _Message _self;
  final $Res Function(_Message) _then;

/// Create a copy of Message
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? conversationId = null,Object? senderId = null,Object? content = null,Object? contentType = null,Object? replyTo = freezed,Object? sequenceNumber = null,Object? clientTimestamp = null,Object? serverTimestamp = freezed,Object? editedAt = freezed,Object? deletedAt = freezed,Object? reactions = null,Object? createdAt = null,Object? isMe = null,}) {
  return _then(_Message(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,replyTo: freezed == replyTo ? _self.replyTo : replyTo // ignore: cast_nullable_to_non_nullable
as String?,sequenceNumber: null == sequenceNumber ? _self.sequenceNumber : sequenceNumber // ignore: cast_nullable_to_non_nullable
as int,clientTimestamp: null == clientTimestamp ? _self.clientTimestamp : clientTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime,serverTimestamp: freezed == serverTimestamp ? _self.serverTimestamp : serverTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,editedAt: freezed == editedAt ? _self.editedAt : editedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
