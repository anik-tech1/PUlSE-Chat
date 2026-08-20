import 'package:freezed_annotation/freezed_annotation.dart';

part 'presence_circle.freezed.dart';
part 'presence_circle.g.dart';

@freezed
abstract class PresenceCircle with _$PresenceCircle {
  const factory PresenceCircle({
    @JsonKey(name: '\$id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'visibility') @Default('limited') String visibility,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'member_count') @Default(0) int memberCount,
  }) = _PresenceCircle;

  factory PresenceCircle.fromJson(Map<String, dynamic> json) => _$PresenceCircleFromJson(json);
}
