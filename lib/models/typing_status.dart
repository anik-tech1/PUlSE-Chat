import 'package:freezed_annotation/freezed_annotation.dart';

part 'typing_status.freezed.dart';
part 'typing_status.g.dart';

@freezed
abstract class TypingStatus with _$TypingStatus {
  const factory TypingStatus({
    @JsonKey(name: '\$id') required String id,
    @JsonKey(name: 'conversation_id') required String conversationId,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'is_typing') @Default(false) bool isTyping,
    @JsonKey(name: 'expires_at') required DateTime expiresAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _TypingStatus;

  factory TypingStatus.fromJson(Map<String, dynamic> json) => _$TypingStatusFromJson(json);
}
