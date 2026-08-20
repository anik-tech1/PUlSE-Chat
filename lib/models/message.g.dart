// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
  id: json[r'$id'] as String,
  conversationId: json['conversation_id'] as String,
  senderId: json['sender_id'] as String,
  content: json['content'] as String,
  contentType: json['content_type'] as String? ?? 'text',
  replyTo: json['reply_to'] as String?,
  sequenceNumber: (json['sequence_number'] as num).toInt(),
  clientTimestamp: DateTime.parse(json['client_timestamp'] as String),
  serverTimestamp: json['server_timestamp'] == null
      ? null
      : DateTime.parse(json['server_timestamp'] as String),
  editedAt: json['edited_at'] == null
      ? null
      : DateTime.parse(json['edited_at'] as String),
  deletedAt: json['deleted_at'] == null
      ? null
      : DateTime.parse(json['deleted_at'] as String),
  reactions: json['reactions'] as String? ?? '{}',
  createdAt: DateTime.parse(json['created_at'] as String),
  isMe: json['is_me'] as bool? ?? false,
);

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
  r'$id': instance.id,
  'conversation_id': instance.conversationId,
  'sender_id': instance.senderId,
  'content': instance.content,
  'content_type': instance.contentType,
  'reply_to': instance.replyTo,
  'sequence_number': instance.sequenceNumber,
  'client_timestamp': instance.clientTimestamp.toIso8601String(),
  'server_timestamp': instance.serverTimestamp?.toIso8601String(),
  'edited_at': instance.editedAt?.toIso8601String(),
  'deleted_at': instance.deletedAt?.toIso8601String(),
  'reactions': instance.reactions,
  'created_at': instance.createdAt.toIso8601String(),
  'is_me': instance.isMe,
};
