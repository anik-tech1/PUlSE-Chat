import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../models/message.dart';
import '../../providers/appwrite/appwrite_provider.dart';
import '../../providers/auth/auth_provider.dart';
import '../../providers/messages/messages_provider.dart';
import '../../providers/typing/typing_provider.dart';
import '../../services/realtime/realtime_service.dart';
import '../../widgets/chat/chat_input.dart';
import '../../widgets/chat/message_bubble.dart';
import '../../widgets/chat/typing_indicator.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;
  final String conversationName;

  const ChatScreen({
    super.key,
    required this.conversationId,
    required this.conversationName,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _scrollController = ScrollController();
  RealtimeService? _realtimeService;
  StreamSubscription? _messageSub;
  StreamSubscription? _typingSub;
  Message? _replyToMessage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initChat();
    });
  }

  void _initChat() {
    final messagesNotifier = ref.read(messagesProvider.notifier);
    messagesNotifier.init(widget.conversationId);

    ref.read(typingProvider.notifier).setActiveConversation(widget.conversationId);

    _setupRealtimeSubscriptions();
  }

  void _setupRealtimeSubscriptions() {
    _realtimeService = ref.read(realtimeServiceProvider);

    _realtimeService!.subscribeToMessages(widget.conversationId);
    _realtimeService!.subscribeToTyping(widget.conversationId);

    _messageSub = _realtimeService!.messagesStream.listen((payload) {
      if (!mounted) return;
      final message = Message.fromJson(payload);
      final currentUserId = ref.read(authProvider).user?.$id;
      ref.read(messagesProvider.notifier).addIncomingMessage(
        message.copyWith(isMe: message.senderId != currentUserId),
      );
    });

    _typingSub = _realtimeService!.typingStream.listen((payload) {
      if (!mounted) return;
      final userId = payload['user_id'] ?? '';
      final isTyping = payload['is_typing'] ?? false;
      ref.read(typingProvider.notifier).handleTypingEvent(
        conversationId: widget.conversationId,
        userId: userId,
        isTyping: isTyping,
      );
    });
  }

  @override
  void dispose() {
    _messageSub?.cancel();
    _typingSub?.cancel();
    _scrollController.dispose();
    ref.read(typingProvider.notifier).setActiveConversation(null);
    ref.read(typingProvider.notifier).onStopTyping(
      conversationId: widget.conversationId,
      userId: ref.read(authProvider).user?.$id ?? '',
    );
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(messagesProvider.notifier).loadMore();
    }
  }

  void _sendMessage(String content) {
    final replyTo = _replyToMessage?.id;
    setState(() => _replyToMessage = null);

    ref.read(messagesProvider.notifier).sendMessage(
      content: content,
      replyTo: replyTo,
    );

    ref.read(typingProvider.notifier).onStopTyping(
      conversationId: widget.conversationId,
      userId: ref.read(authProvider).user?.$id ?? '',
    );
  }

  void _onTextChanged(String text) {
    if (text.isNotEmpty) {
      ref.read(typingProvider.notifier).onTextChanged(
        conversationId: widget.conversationId,
        userId: ref.read(authProvider).user?.$id ?? '',
      );
    }
  }

  void _setReplyTo(Message? message) {
    setState(() => _replyToMessage = message);
  }

  @override
  Widget build(BuildContext context) {
    final messagesState = ref.watch(messagesProvider);
    final typingState = ref.watch(typingProvider);
    final isTyping = typingState.isAnyoneTyping(widget.conversationId);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primary.withValues(alpha: 0.2),
              child: Text(
                widget.conversationName.isNotEmpty
                    ? widget.conversationName[0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.conversationName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isTyping)
                  const Row(
                    children: [
                      TypingIndicator(),
                      SizedBox(width: 4),
                      Text(
                        'typing...',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  )
                else
                  const Text(
                    'Online',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.online,
                    ),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.phone_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.videocam_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messagesState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : messagesState.messages.isEmpty
                    ? const Center(
                        child: Text(
                          'No messages yet',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        reverse: true,
                        padding: const EdgeInsets.all(16),
                        itemCount: messagesState.messages.length,
                        itemBuilder: (context, index) {
                          final message = messagesState.messages[index];
                          final showAvatar = index == messagesState.messages.length - 1 ||
                              messagesState.messages[index + 1].senderId !=
                                  message.senderId;

                          return GestureDetector(
                            onLongPress: () => _showMessageOptions(message),
                            child: MessageBubble(
                              content: message.deletedAt != null
                                  ? 'This message was deleted'
                                  : message.content,
                              isMe: message.isMe,
                              timestamp: message.createdAt,
                              showAvatar: showAvatar,
                              senderInitial: message.senderId.isNotEmpty
                                  ? message.senderId[0].toUpperCase()
                                  : '?',
                              deliveryStatus: message.isMe ? 'sent' : null,
                              isDeleted: message.deletedAt != null,
                            ),
                          );
                        },
                      ),
          ),
          if (_replyToMessage != null)
            _buildReplyPreview(),
          ChatInput(
            onSend: _sendMessage,
            onTextChanged: _onTextChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildReplyPreview() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        border: Border(
          top: BorderSide(color: AppColors.divider),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.reply, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Replying to ${_replyToMessage!.isMe ? 'yourself' : widget.conversationName}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  _replyToMessage!.content,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 16),
            onPressed: () => setState(() => _replyToMessage = null),
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  void _showMessageOptions(Message message) {
    final isOwnMessage = message.isMe;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textHint,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 8),
            if (isOwnMessage) ...[
              ListTile(
                leading: const Icon(Icons.edit, color: AppColors.textPrimary),
                title: const Text('Edit'),
                onTap: () {
                  Navigator.pop(context);
                  _showEditDialog(message);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: AppColors.error),
                title: const Text('Delete', style: TextStyle(color: AppColors.error)),
                onTap: () {
                  Navigator.pop(context);
                  _deleteMessage(message);
                },
              ),
            ],
            ListTile(
              leading: const Icon(Icons.reply, color: AppColors.textPrimary),
              title: const Text('Reply'),
              onTap: () {
                Navigator.pop(context);
                _setReplyTo(message);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(Message message) {
    final controller = TextEditingController(text: message.content);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Edit Message'),
        content: TextField(
          controller: controller,
          maxLines: null,
          decoration: const InputDecoration(hintText: 'Edit message...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newContent = controller.text.trim();
              if (newContent.isNotEmpty && newContent != message.content) {
                ref.read(messagesProvider.notifier).editMessage(
                  message.id,
                  newContent,
                );
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteMessage(Message message) {
    ref.read(messagesProvider.notifier).deleteMessage(message.id);
  }
}
