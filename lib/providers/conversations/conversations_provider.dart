import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/conversation.dart';
import '../../services/database/database_service.dart';
import '../appwrite/appwrite_provider.dart';
import '../auth/auth_provider.dart';

class ConversationsState {
  final List<Conversation> conversations;
  final bool isLoading;
  final String? error;

  const ConversationsState({
    this.conversations = const [],
    this.isLoading = false,
    this.error,
  });

  ConversationsState copyWith({
    List<Conversation>? conversations,
    bool? isLoading,
    String? error,
  }) {
    return ConversationsState(
      conversations: conversations ?? this.conversations,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ConversationsNotifier extends Notifier<ConversationsState> {
  Timer? _refreshTimer;

  @override
  ConversationsState build() {
    ref.listen(authProvider, (prev, next) {
      if (next.user != null) {
        _startLoading();
      } else {
        _refreshTimer?.cancel();
      }
    });

    final authState = ref.read(authProvider);
    if (authState.user != null) {
      Future.microtask(() => _startLoading());
    }

    ref.onDispose(() {
      _refreshTimer?.cancel();
    });

    return const ConversationsState();
  }

  void _startLoading() {
    loadConversations();
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      loadConversations();
    });
  }

  DatabaseService get _dbService => ref.read(databaseServiceProvider);

  Future<void> loadConversations() async {
    final userId = ref.read(authProvider).user?.$id;
    if (userId == null) return;
    try {
      state = state.copyWith(isLoading: true);
      final conversations = await _dbService.getConversations(userId);
      state = state.copyWith(conversations: conversations, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<Conversation> createConversation({
    required String type,
    required String createdBy,
    String? name,
    List<String>? participantIds,
  }) async {
    final conversation = await _dbService.createConversation(
      type: type,
      createdBy: createdBy,
      name: name,
      participantIds: participantIds,
    );
    state = state.copyWith(conversations: [conversation, ...state.conversations]);
    return conversation;
  }
}

final conversationsProvider = NotifierProvider<ConversationsNotifier, ConversationsState>(() {
  return ConversationsNotifier();
});
