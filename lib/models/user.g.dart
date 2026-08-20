// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  id: json[r'$id'] as String,
  username: json['username'] as String,
  displayName: json['display_name'] as String,
  avatarUrl: json['avatar_url'] as String?,
  bio: json['bio'] as String? ?? '',
  status: json['status'] as String? ?? 'offline',
  lastActiveAt: json['last_active_at'] == null
      ? null
      : DateTime.parse(json['last_active_at'] as String),
  statusMessage: json['status_message'] as String?,
  readReceiptsEnabled: json['read_receipts_enabled'] as bool? ?? true,
  typingIndicatorsEnabled: json['typing_indicators_enabled'] as bool? ?? true,
  fcmToken: json['fcm_token'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  r'$id': instance.id,
  'username': instance.username,
  'display_name': instance.displayName,
  'avatar_url': instance.avatarUrl,
  'bio': instance.bio,
  'status': instance.status,
  'last_active_at': instance.lastActiveAt?.toIso8601String(),
  'status_message': instance.statusMessage,
  'read_receipts_enabled': instance.readReceiptsEnabled,
  'typing_indicators_enabled': instance.typingIndicatorsEnabled,
  'fcm_token': instance.fcmToken,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};
