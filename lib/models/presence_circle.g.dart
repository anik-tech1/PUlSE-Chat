// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presence_circle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PresenceCircle _$PresenceCircleFromJson(Map<String, dynamic> json) =>
    _PresenceCircle(
      id: json[r'$id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      visibility: json['visibility'] as String? ?? 'limited',
      createdAt: DateTime.parse(json['created_at'] as String),
      memberCount: (json['member_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PresenceCircleToJson(_PresenceCircle instance) =>
    <String, dynamic>{
      r'$id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'visibility': instance.visibility,
      'created_at': instance.createdAt.toIso8601String(),
      'member_count': instance.memberCount,
    };
