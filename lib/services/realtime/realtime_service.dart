import 'dart:async';
import 'package:appwrite/appwrite.dart';
import '../appwrite/appwrite_service.dart';

class RealtimeService {
  final _realtime = AppwriteService.realtime;
  final _messagesController = StreamController<Map<String, dynamic>>.broadcast();
  final _typingController = StreamController<Map<String, dynamic>>.broadcast();
  final _presenceController = StreamController<Map<String, dynamic>>.broadcast();
  final _conversationController = StreamController<Map<String, dynamic>>.broadcast();
  final _deliveryController = StreamController<Map<String, dynamic>>.broadcast();

  RealtimeSubscription? _messagesSub;
  RealtimeSubscription? _typingSub;
  RealtimeSubscription? _presenceSub;
  RealtimeSubscription? _conversationSub;
  RealtimeSubscription? _deliverySub;

  Stream<Map<String, dynamic>> get messagesStream => _messagesController.stream;
  Stream<Map<String, dynamic>> get typingStream => _typingController.stream;
  Stream<Map<String, dynamic>> get presenceStream => _presenceController.stream;
  Stream<Map<String, dynamic>> get conversationStream => _conversationController.stream;
  Stream<Map<String, dynamic>> get deliveryStream => _deliveryController.stream;

  void subscribeToMessages(String conversationId) {
    _messagesSub?.close();
    _messagesSub = _realtime.subscribe([
      'databases.pulse.tables.messages.rows',
    ]);

    _messagesSub?.stream.listen((message) {
      if (message.events.any((e) => e.contains('messages'))) {
        final payload = message.payload;
        if (payload['conversation_id'] == conversationId) {
          _messagesController.add(payload);
        }
      }
    });
  }

  void subscribeToTyping(String conversationId) {
    _typingSub?.close();
    _typingSub = _realtime.subscribe([
      'databases.pulse.tables.typing_status.rows',
    ]);

    _typingSub?.stream.listen((message) {
      if (message.events.any((e) => e.contains('typing_status'))) {
        final payload = message.payload;
        if (payload['conversation_id'] == conversationId) {
          _typingController.add(payload);
        }
      }
    });
  }

  void subscribeToPresence() {
    _presenceSub?.close();
    _presenceSub = _realtime.subscribe([
      'databases.pulse.tables.users.rows',
    ]);

    _presenceSub?.stream.listen((message) {
      if (message.events.any((e) => e.contains('users'))) {
        _presenceController.add(message.payload);
      }
    });
  }

  void subscribeToConversations() {
    _conversationSub?.close();
    _conversationSub = _realtime.subscribe([
      'databases.pulse.tables.conversations.rows',
    ]);

    _conversationSub?.stream.listen((message) {
      if (message.events.any((e) => e.contains('conversations'))) {
        _conversationController.add(message.payload);
      }
    });
  }

  void subscribeToDeliveryStates(String userId) {
    _deliverySub?.close();
    _deliverySub = _realtime.subscribe([
      'databases.pulse.tables.delivery_state.rows',
    ]);

    _deliverySub?.stream.listen((message) {
      if (message.events.any((e) => e.contains('delivery_state'))) {
        final payload = message.payload;
        if (payload['recipient_id'] == userId) {
          _deliveryController.add(payload);
        }
      }
    });
  }

  void dispose() {
    _messagesSub?.close();
    _typingSub?.close();
    _presenceSub?.close();
    _conversationSub?.close();
    _deliverySub?.close();
    _messagesController.close();
    _typingController.close();
    _presenceController.close();
    _conversationController.close();
    _deliveryController.close();
  }
}
