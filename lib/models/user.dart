import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    @JsonKey(name: '\$id') required String id,
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'display_name') required String displayName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'bio') @Default('') String bio,
    @JsonKey(name: 'status') @Default('offline') String status,
    @JsonKey(name: 'last_active_at') DateTime? lastActiveAt,
    @JsonKey(name: 'status_message') String? statusMessage,
    @JsonKey(name: 'read_receipts_enabled') @Default(true) bool readReceiptsEnabled,
    @JsonKey(name: 'typing_indicators_enabled') @Default(true) bool typingIndicatorsEnabled,
    @JsonKey(name: 'fcm_token') String? fcmToken,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);
}
