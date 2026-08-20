import 'dart:async';
import 'package:appwrite/appwrite.dart';
import '../appwrite/appwrite_service.dart';
import '../../core/constants/appwrite_config.dart';

class TypingService {
  final _tablesDb = AppwriteService.tablesDb;
  Timer? _typingTimer;

  Future<void> setTyping({
    required String conversationId,
    required String userId,
    required bool isTyping,
  }) async {
    try {
      final rows = await _tablesDb.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'typing_status',
        queries: [
          Query.equal('conversation_id', conversationId),
          Query.equal('user_id', userId),
        ],
      );

      final now = DateTime.now();
      final expiresAt = isTyping
          ? now.add(const Duration(seconds: 5)).toIso8601String()
          : now.toIso8601String();

      if (rows.rows.isNotEmpty) {
        await _tablesDb.updateRow(
          databaseId: AppwriteConfig.databaseId,
          tableId: 'typing_status',
          rowId: rows.rows.first.$id,
          data: {
            'is_typing': isTyping,
            'expires_at': expiresAt,
            'updated_at': now.toIso8601String(),
          },
        );
      } else {
        await _tablesDb.createRow(
          databaseId: AppwriteConfig.databaseId,
          tableId: 'typing_status',
          rowId: ID.unique(),
          permissions: [
            Permission.read(Role.any()),
            Permission.update(Role.user(userId)),
          ],
          data: {
            'conversation_id': conversationId,
            'user_id': userId,
            'is_typing': isTyping,
            'expires_at': expiresAt,
            'updated_at': now.toIso8601String(),
          },
        );
      }
    } catch (e) {
      // ignore
    }
  }

  void startTypingDebounced({
    required String conversationId,
    required String userId,
  }) {
    _typingTimer?.cancel();
    setTyping(conversationId: conversationId, userId: userId, isTyping: true);
    _typingTimer = Timer(const Duration(seconds: 3), () {
      setTyping(conversationId: conversationId, userId: userId, isTyping: false);
    });
  }

  void stopTyping({
    required String conversationId,
    required String userId,
  }) {
    _typingTimer?.cancel();
    setTyping(conversationId: conversationId, userId: userId, isTyping: false);
  }

  void dispose() {
    _typingTimer?.cancel();
  }
}
