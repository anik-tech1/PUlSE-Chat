import 'package:hive/hive.dart';

class CachedMessage extends HiveObject {
  final String id;
  final String conversationId;
  final String senderId;
  final String content;
  final String contentType;
  final String? replyTo;
  final int sequenceNumber;
  final DateTime clientTimestamp;
  final DateTime? serverTimestamp;
  final DateTime? deletedAt;
  final String reactions;
  final DateTime createdAt;
  final bool isMe;

  CachedMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.content,
    this.contentType = 'text',
    this.replyTo,
    required this.sequenceNumber,
    required this.clientTimestamp,
    this.serverTimestamp,
    this.deletedAt,
    this.reactions = '{}',
    required this.createdAt,
    this.isMe = false,
  });

  factory CachedMessage.fromJson(Map<String, dynamic> json) {
    return CachedMessage(
      id: json['\$id'] ?? '',
      conversationId: json['conversation_id'] ?? '',
      senderId: json['sender_id'] ?? '',
      content: json['content'] ?? '',
      contentType: json['content_type'] ?? 'text',
      replyTo: json['reply_to'],
      sequenceNumber: json['sequence_number'] ?? 0,
      clientTimestamp: DateTime.parse(json['client_timestamp'] ?? DateTime.now().toIso8601String()),
      serverTimestamp: json['server_timestamp'] != null ? DateTime.parse(json['server_timestamp']) : null,
      deletedAt: json['deleted_at'] != null ? DateTime.parse(json['deleted_at']) : null,
      reactions: json['reactions'] ?? '{}',
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      isMe: json['is_me'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '\$id': id,
      'conversation_id': conversationId,
      'sender_id': senderId,
      'content': content,
      'content_type': contentType,
      'reply_to': replyTo,
      'sequence_number': sequenceNumber,
      'client_timestamp': clientTimestamp.toIso8601String(),
      'server_timestamp': serverTimestamp?.toIso8601String(),
      'deleted_at': deletedAt?.toIso8601String(),
      'reactions': reactions,
      'created_at': createdAt.toIso8601String(),
      'is_me': isMe,
    };
  }
}

class CachedMessageAdapter extends TypeAdapter<CachedMessage> {
  @override
  final int typeId = 0;

  @override
  CachedMessage read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numOfFields; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return CachedMessage(
      id: fields[0] as String,
      conversationId: fields[1] as String,
      senderId: fields[2] as String,
      content: fields[3] as String,
      contentType: fields[4] as String,
      replyTo: fields[5] as String?,
      sequenceNumber: fields[6] as int,
      clientTimestamp: fields[7] as DateTime,
      serverTimestamp: fields[8] as DateTime?,
      deletedAt: fields[9] as DateTime?,
      reactions: fields[10] as String,
      createdAt: fields[11] as DateTime,
      isMe: fields[12] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, CachedMessage obj) {
    writer.writeByte(13);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.conversationId);
    writer.writeByte(2);
    writer.write(obj.senderId);
    writer.writeByte(3);
    writer.write(obj.content);
    writer.writeByte(4);
    writer.write(obj.contentType);
    writer.writeByte(5);
    writer.write(obj.replyTo);
    writer.writeByte(6);
    writer.write(obj.sequenceNumber);
    writer.writeByte(7);
    writer.write(obj.clientTimestamp);
    writer.writeByte(8);
    writer.write(obj.serverTimestamp);
    writer.writeByte(9);
    writer.write(obj.deletedAt);
    writer.writeByte(10);
    writer.write(obj.reactions);
    writer.writeByte(11);
    writer.write(obj.createdAt);
    writer.writeByte(12);
    writer.write(obj.isMe);
  }
}
