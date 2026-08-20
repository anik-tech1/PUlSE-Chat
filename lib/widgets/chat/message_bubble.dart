import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class MessageBubble extends StatelessWidget {
  final String content;
  final bool isMe;
  final DateTime timestamp;
  final String? deliveryStatus;
  final bool showAvatar;
  final String? senderInitial;
  final bool isDeleted;
  final String? replyToContent;
  final String? replyToSender;
  final Map<String, List<String>>? reactions;
  final String? currentUserId;
  final Function(String)? onReactionTap;

  const MessageBubble({
    super.key,
    required this.content,
    required this.isMe,
    required this.timestamp,
    this.deliveryStatus,
    this.showAvatar = false,
    this.senderInitial,
    this.isDeleted = false,
    this.replyToContent,
    this.replyToSender,
    this.reactions,
    this.currentUserId,
    this.onReactionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && showAvatar)
            CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.primary.withValues(alpha: 0.2),
              child: Text(
                senderInitial ?? '?',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else if (!isMe)
            const SizedBox(width: 32),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: isDeleted
                    ? AppColors.surfaceLight.withValues(alpha: 0.5)
                    : isMe
                        ? AppColors.primary
                        : AppColors.surfaceLight,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isMe ? 16 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (replyToContent != null) ...[
                    Container(
                      padding: const EdgeInsets.all(6),
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            replyToSender ?? '',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isMe
                                  ? Colors.white.withValues(alpha: 0.8)
                                  : AppColors.primary,
                            ),
                          ),
                          Text(
                            replyToContent!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: isMe
                                  ? Colors.white.withValues(alpha: 0.7)
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  Text(
                    isDeleted ? 'This message was deleted' : content,
                    style: TextStyle(
                      color: isMe ? Colors.white : AppColors.textPrimary,
                      fontSize: 15,
                      height: 1.4,
                      fontStyle: isDeleted ? FontStyle.italic : FontStyle.normal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}',
                        style: TextStyle(
                          fontSize: 11,
                          color: isMe
                              ? Colors.white.withValues(alpha: 0.7)
                              : AppColors.textHint,
                        ),
                      ),
                      if (isMe && deliveryStatus != null) ...[
                        const SizedBox(width: 4),
                        _buildDeliveryIcon(deliveryStatus!),
                      ],
                    ],
                  ),
                  if (reactions != null && reactions!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    _buildReactions(),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (isMe) const SizedBox(width: 32),
        ],
      ),
    );
  }

  Widget _buildReactions() {
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: reactions!.entries.map((entry) {
        final emoji = entry.key;
        final users = entry.value;
        final isMine = currentUserId != null && users.contains(currentUserId);

        return GestureDetector(
          onTap: onReactionTap != null ? () => onReactionTap!(emoji) : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isMine
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
              border: isMine
                  ? Border.all(color: AppColors.primary.withValues(alpha: 0.5))
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 2),
                Text(
                  '${users.length}',
                  style: TextStyle(
                    fontSize: 10,
                    color: isMe
                        ? Colors.white.withValues(alpha: 0.8)
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDeliveryIcon(String status) {
    IconData icon;
    Color color;

    switch (status) {
      case 'sending':
        icon = Icons.access_time;
        color = Colors.white.withValues(alpha: 0.7);
        break;
      case 'sent':
        icon = Icons.check;
        color = Colors.white.withValues(alpha: 0.7);
        break;
      case 'delivered':
        icon = Icons.done_all;
        color = Colors.white.withValues(alpha: 0.7);
        break;
      case 'read':
        icon = Icons.done_all;
        color = AppColors.primaryLight;
        break;
      default:
        icon = Icons.access_time;
        color = Colors.white.withValues(alpha: 0.7);
    }

    return Icon(icon, size: 14, color: color);
  }
}
