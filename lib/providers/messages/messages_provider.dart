import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/message.dart';
import '../../services/database/database_service.dart';
import '../appwrite/appwrite_provider.dart';
import '../auth/auth_provider.dart';

class MessagesState {
  final List<Message> messages;
  final bool isLoading;
  final String? error;
  final bool hasMore;

  const MessagesState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
    this.hasMore = true,
  });

  MessagesState copyWith({
    List<Message>? messages,
    bool? isLoading,
    String? error,
    bool? hasMore,
  }) {
    return MessagesState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class MessagesNotifier extends Notifier<MessagesState> {
  String _conversationId = '';

  void init(String conversationId) {
    _conversationId = conversationId;
    loadMessages();
  }

  @override
  MessagesState build() {
    return const MessagesState();
  }

  DatabaseService get _dbService => ref.read(databaseServiceProvider);

  Future<void> loadMessages() async {
    if (_conversationId.isEmpty) return;
    try {
      state = state.copyWith(isLoading: true);
      final messages = await _dbService.getMessages(
        conversationId: _conversationId,
      );
      final userId = ref.read(authProvider).user?.$id;
      final marked = messages.map((m) {
        return m.copyWith(isMe: m.senderId == userId);
      }).toList();
      state = state.copyWith(messages: marked, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (_conversationId.isEmpty || !state.hasMore || state.messages.isEmpty) return;
    try {
      final oldest = state.messages.last;
      final moreMessages = await _dbService.getMessages(
        conversationId: _conversationId,
        before: oldest.id,
      );
      if (moreMessages.isEmpty) {
        state = state.copyWith(hasMore: false);
        return;
      }
      final userId = ref.read(authProvider).user?.$id;
      final marked = moreMessages.map((m) {
        return m.copyWith(isMe: m.senderId == userId);
      }).toList();
      state = state.copyWith(messages: [...state.messages, ...marked]);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void addIncomingMessage(Message message) {
    final exists = state.messages.any((m) => m.id == message.id);
    if (!exists) {
      state = state.copyWith(messages: [message, ...state.messages]);
    }
  }

  Future<Message> sendMessage({
    required String content,
    String? replyTo,
  }) async {
    if (_conversationId.isEmpty) throw Exception('No conversation selected');
    final userId = ref.read(authProvider).user?.$id;
    if (userId == null) throw Exception('Not authenticated');

    final nextSeq = state.messages.isEmpty
        ? 1
        : (state.messages.map((m) => m.sequenceNumber).reduce((a, b) => a > b ? a : b) + 1);

    final message = await _dbService.sendMessage(
      conversationId: _conversationId,
      senderId: userId,
      content: content,
      sequenceNumber: nextSeq,
      replyTo: replyTo,
    );

    final sentMessage = message.copyWith(isMe: true);
    state = state.copyWith(messages: [sentMessage, ...state.messages]);

    await _dbService.updateConversationLastMessage(
      conversationId: _conversationId,
      lastMessageText: content,
      lastMessageAt: message.createdAt,
      newSeq: nextSeq,
    );

    return sentMessage;
  }

  Future<void> editMessage(String messageId, String newContent) async {
    try {
      await _dbService.editMessage(messageId, newContent);
      state = state.copyWith(
        messages: state.messages.map((m) {
          if (m.id == messageId) {
            return m.copyWith(
              content: newContent,
              editedAt: DateTime.now(),
            );
          }
          return m;
        }).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> deleteMessage(String messageId) async {
    try {
      await _dbService.deleteMessage(messageId);
      state = state.copyWith(
        messages: state.messages.map((m) {
          if (m.id == messageId) {
            return m.copyWith(deletedAt: DateTime.now());
          }
          return m;
        }).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> addReaction(String messageId, String emoji) async {
    try {
      final message = state.messages.firstWhere((m) => m.id == messageId);
      final reactions = _parseReactions(message.reactions);
      final currentUserId = ref.read(authProvider).user?.$id;
      if (currentUserId == null) return;

      final users = reactions[emoji] ?? [];
      if (users.contains(currentUserId)) {
        users.remove(currentUserId);
      } else {
        users.add(currentUserId);
      }
      reactions[emoji] = users;

      final reactionsJson = _encodeReactions(reactions);
      await _dbService.updateMessageReactions(messageId, reactionsJson);

      state = state.copyWith(
        messages: state.messages.map((m) {
          if (m.id == messageId) {
            return m.copyWith(reactions: reactionsJson);
          }
          return m;
        }).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Map<String, List<String>> _parseReactions(String reactionsStr) {
    if (reactionsStr.isEmpty || reactionsStr == '{}') return {};
    try {
      final Map<String, dynamic> parsed = Map.from(reactionsStr as dynamic);
      return parsed.map((k, v) => MapEntry(k, List<String>.from(v)));
    } catch (e) {
      return {};
    }
  }

  String _encodeReactions(Map<String, List<String>> reactions) {
    if (reactions.isEmpty) return '{}';
    final filtered = reactions..removeWhere((_, users) => users.isEmpty);
    return filtered.toString();
  }
}

final messagesProvider = NotifierProvider<MessagesNotifier, MessagesState>(() {
  return MessagesNotifier();
});
