import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';
part 'message.g.dart';

@freezed
abstract class Message with _$Message {
  const factory Message({
    @JsonKey(name: '\$id') required String id,
    @JsonKey(name: 'conversation_id') required String conversationId,
    @JsonKey(name: 'sender_id') required String senderId,
    @JsonKey(name: 'content') required String content,
    @JsonKey(name: 'content_type') @Default('text') String contentType,
    @JsonKey(name: 'reply_to') String? replyTo,
    @JsonKey(name: 'sequence_number') required int sequenceNumber,
    @JsonKey(name: 'client_timestamp') required DateTime clientTimestamp,
    @JsonKey(name: 'server_timestamp') DateTime? serverTimestamp,
    @JsonKey(name: 'edited_at') DateTime? editedAt,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
    @JsonKey(name: 'reactions') @Default('{}') String reactions,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_me') @Default(false) bool isMe,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
}
