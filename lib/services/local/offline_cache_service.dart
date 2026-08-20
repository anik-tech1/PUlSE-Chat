import 'package:hive/hive.dart';
import '../../models/message.dart';
import '../../local/cached_message.dart';

class OfflineCacheService {
  Box<CachedMessage>? _box;

  Future<void> init() async {
    try {
      _box = Hive.box<CachedMessage>('cached_messages');
    } catch (e) {
      // ignore
    }
  }

  Future<void> cacheMessages(String conversationId, List<Message> messages) async {
    if (_box == null) return;
    try {
      for (final message in messages) {
        final cached = CachedMessage(
          id: message.id,
          conversationId: message.conversationId,
          senderId: message.senderId,
          content: message.content,
          contentType: message.contentType,
          replyTo: message.replyTo,
          sequenceNumber: message.sequenceNumber,
          clientTimestamp: message.clientTimestamp,
          serverTimestamp: message.serverTimestamp,
          deletedAt: message.deletedAt,
          reactions: message.reactions,
          createdAt: message.createdAt,
          isMe: message.isMe,
        );
        await _box!.put(message.id, cached);
      }
    } catch (e) {
      // ignore
    }
  }

  List<Message> getCachedMessages(String conversationId) {
    if (_box == null) return [];
    try {
      return _box!.values
          .where((m) => m.conversationId == conversationId)
          .map((m) => Message(
                id: m.id,
                conversationId: m.conversationId,
                senderId: m.senderId,
                content: m.content,
                contentType: m.contentType,
                replyTo: m.replyTo,
                sequenceNumber: m.sequenceNumber,
                clientTimestamp: m.clientTimestamp,
                serverTimestamp: m.serverTimestamp,
                deletedAt: m.deletedAt,
                reactions: m.reactions,
                createdAt: m.createdAt,
                isMe: m.isMe,
              ))
          .toList()
        ..sort((a, b) => b.sequenceNumber.compareTo(a.sequenceNumber));
    } catch (e) {
      return [];
    }
  }

  Future<void> cacheSentMessage(Message message) async {
    if (_box == null) return;
    try {
      final cached = CachedMessage(
        id: message.id,
        conversationId: message.conversationId,
        senderId: message.senderId,
        content: message.content,
        contentType: message.contentType,
        replyTo: message.replyTo,
        sequenceNumber: message.sequenceNumber,
        clientTimestamp: message.clientTimestamp,
        serverTimestamp: message.serverTimestamp,
        deletedAt: message.deletedAt,
        reactions: message.reactions,
        createdAt: message.createdAt,
        isMe: message.isMe,
      );
      await _box!.put(message.id, cached);
    } catch (e) {
      // ignore
    }
  }

  Future<void> deleteCachedMessage(String messageId) async {
    if (_box == null) return;
    try {
      await _box!.delete(messageId);
    } catch (e) {
      // ignore
    }
  }

  Future<void> clearConversationCache(String conversationId) async {
    if (_box == null) return;
    try {
      final keysToDelete = _box!.values
          .where((m) => m.conversationId == conversationId)
          .map((m) => m.id)
          .toList();
      for (final key in keysToDelete) {
        await _box!.delete(key);
      }
    } catch (e) {
      // ignore
    }
  }
}
