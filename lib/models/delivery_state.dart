import 'package:freezed_annotation/freezed_annotation.dart';

part 'delivery_state.freezed.dart';
part 'delivery_state.g.dart';

@freezed
abstract class DeliveryState with _$DeliveryState {
  const factory DeliveryState({
    @JsonKey(name: '\$id') required String id,
    @JsonKey(name: 'message_id') required String messageId,
    @JsonKey(name: 'recipient_id') required String recipientId,
    @JsonKey(name: 'status') @Default('pending') String status,
    @JsonKey(name: 'sent_at') DateTime? sentAt,
    @JsonKey(name: 'delivered_at') DateTime? deliveredAt,
    @JsonKey(name: 'read_at') DateTime? readAt,
  }) = _DeliveryState;

  factory DeliveryState.fromJson(Map<String, dynamic> json) => _$DeliveryStateFromJson(json);
}
