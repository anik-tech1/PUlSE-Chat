// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'typing_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TypingStatus _$TypingStatusFromJson(Map<String, dynamic> json) =>
    _TypingStatus(
      id: json[r'$id'] as String,
      conversationId: json['conversation_id'] as String,
      userId: json['user_id'] as String,
      isTyping: json['is_typing'] as bool? ?? false,
      expiresAt: DateTime.parse(json['expires_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$TypingStatusToJson(_TypingStatus instance) =>
    <String, dynamic>{
      r'$id': instance.id,
      'conversation_id': instance.conversationId,
      'user_id': instance.userId,
      'is_typing': instance.isTyping,
      'expires_at': instance.expiresAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
