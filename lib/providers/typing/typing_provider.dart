import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../local/reply_metrics.dart';
import '../../models/message.dart';
import '../../models/presence_circle.dart';
import '../../services/database/database_service.dart';
import '../../services/typing/typing_service.dart';
import '../appwrite/appwrite_provider.dart';
import '../auth/auth_provider.dart';

class TypingState {
  final Map<String, bool> typingUsers;
  final String? activeConversationId;

  const TypingState({
    this.typingUsers = const {},
    this.activeConversationId,
  });

  TypingState copyWith({
    Map<String, bool>? typingUsers,
    String? activeConversationId,
    bool clearActiveConversation = false,
  }) {
    return TypingState(
      typingUsers: typingUsers ?? this.typingUsers,
      activeConversationId:
          clearActiveConversation ? null : (activeConversationId ?? this.activeConversationId),
    );
  }

  bool isAnyoneTyping(String conversationId) {
    return typingUsers.entries
        .where((e) => e.key.startsWith(conversationId) && e.value)
        .isNotEmpty;
  }

  List<String> getTypingUsers(String conversationId) {
    return typingUsers.entries
        .where((e) => e.key.startsWith(conversationId) && e.value)
        .map((e) => e.key.split('_').last)
        .toList();
  }
}

class TypingNotifier extends Notifier<TypingState> {
  final TypingService _typingService = TypingService();
  Box<ReplyMetrics>? _metricsBox;

  @override
  TypingState build() {
    try {
      _metricsBox = Hive.box<ReplyMetrics>('reply_metrics');
    } catch (e) {
      // ignore
    }

    ref.onDispose(() {
      _typingService.dispose();
    });

    return const TypingState();
  }

  void setActiveConversation(String? conversationId) {
    state = state.copyWith(
      activeConversationId: conversationId,
      clearActiveConversation: conversationId == null,
    );
  }

  void onTextChanged({
    required String conversationId,
    required String userId,
  }) {
    _typingService.startTypingDebounced(
      conversationId: conversationId,
      userId: userId,
    );
  }

  void onStopTyping({
    required String conversationId,
    required String userId,
  }) {
    _typingService.stopTyping(
      conversationId: conversationId,
      userId: userId,
    );
  }

  void handleTypingEvent({
    required String conversationId,
    required String userId,
    required bool isTyping,
  }) {
    final currentUserId = ref.read(authProvider).user?.$id;
    if (userId == currentUserId) return;

    final key = '${conversationId}_$userId';
    final updated = Map<String, bool>.from(state.typingUsers);
    updated[key] = isTyping;
    state = state.copyWith(typingUsers: updated);
  }

  void updateMetricsOnReply({
    required String contactId,
    required Message replyMessage,
    required DateTime lastSentAt,
  }) {
    if (_metricsBox == null) return;

    var metrics = _metricsBox!.get(contactId);
    metrics ??= ReplyMetrics(contactId: contactId);

    final latency = replyMessage.createdAt.difference(lastSentAt).inMilliseconds;
    metrics.addReply(latency);
    metrics.recordActivity(replyMessage.createdAt.hour);
    _metricsBox!.put(contactId, metrics);
  }

  void updateMetricsOnSend(String contactId) {
    if (_metricsBox == null) return;

    var metrics = _metricsBox!.get(contactId);
    metrics ??= ReplyMetrics(contactId: contactId);

    metrics.addMessageSent();
    _metricsBox!.put(contactId, metrics);
  }

  ReplyMetrics? getMetrics(String contactId) {
    return _metricsBox?.get(contactId);
  }
}

final typingProvider = NotifierProvider<TypingNotifier, TypingState>(() {
  return TypingNotifier();
});

class CirclesState {
  final List<PresenceCircle> circles;
  final bool isLoading;
  final String? error;

  const CirclesState({
    this.circles = const [],
    this.isLoading = false,
    this.error,
  });

  CirclesState copyWith({
    List<PresenceCircle>? circles,
    bool? isLoading,
    String? error,
  }) {
    return CirclesState(
      circles: circles ?? this.circles,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class CirclesNotifier extends Notifier<CirclesState> {
  @override
  CirclesState build() {
    ref.listen(authProvider, (prev, next) {
      if (next.user != null) {
        Future.microtask(() => loadCircles());
      }
    });

    final authState = ref.read(authProvider);
    if (authState.user != null) {
      Future.microtask(() => loadCircles());
    }

    return const CirclesState();
  }

  DatabaseService get _dbService => ref.read(databaseServiceProvider);

  Future<void> loadCircles() async {
    final userId = ref.read(authProvider).user?.$id;
    if (userId == null) return;
    try {
      state = state.copyWith(isLoading: true);
      final circles = await _dbService.getCircles(userId);
      state = state.copyWith(circles: circles, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> createCircle({
    required String name,
    required String visibility,
  }) async {
    final userId = ref.read(authProvider).user?.$id;
    if (userId == null) return;
    final circle = await _dbService.createCircle(
      userId: userId,
      name: name,
      visibility: visibility,
    );
    state = state.copyWith(circles: [circle, ...state.circles]);
  }

  Future<void> deleteCircle(String circleId) async {
    await _dbService.deleteCircle(circleId);
    state = state.copyWith(
      circles: state.circles.where((c) => c.id != circleId).toList(),
    );
  }
}

final circlesProvider = NotifierProvider<CirclesNotifier, CirclesState>(() {
  return CirclesNotifier();
});
