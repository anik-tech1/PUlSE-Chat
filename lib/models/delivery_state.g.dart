// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeliveryState _$DeliveryStateFromJson(Map<String, dynamic> json) =>
    _DeliveryState(
      id: json[r'$id'] as String,
      messageId: json['message_id'] as String,
      recipientId: json['recipient_id'] as String,
      status: json['status'] as String? ?? 'pending',
      sentAt: json['sent_at'] == null
          ? null
          : DateTime.parse(json['sent_at'] as String),
      deliveredAt: json['delivered_at'] == null
          ? null
          : DateTime.parse(json['delivered_at'] as String),
      readAt: json['read_at'] == null
          ? null
          : DateTime.parse(json['read_at'] as String),
    );

Map<String, dynamic> _$DeliveryStateToJson(_DeliveryState instance) =>
    <String, dynamic>{
      r'$id': instance.id,
      'message_id': instance.messageId,
      'recipient_id': instance.recipientId,
      'status': instance.status,
      'sent_at': instance.sentAt?.toIso8601String(),
      'delivered_at': instance.deliveredAt?.toIso8601String(),
      'read_at': instance.readAt?.toIso8601String(),
    };
