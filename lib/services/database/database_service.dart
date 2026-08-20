import 'package:appwrite/appwrite.dart';
import '../appwrite/appwrite_service.dart';
import '../../core/constants/appwrite_config.dart';
import '../../models/conversation.dart';
import '../../models/message.dart';
import '../../models/presence_circle.dart';

class DatabaseService {
  final _tablesDb = AppwriteService.tablesDb;

  Future<List<Conversation>> getConversations(String userId) async {
    try {
      final result = await _tablesDb.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'conversations',
        queries: [
          Query.orderDesc('last_message_at'),
          Query.limit(50),
        ],
      );
      return result.rows.map((row) => Conversation.fromJson({...row.data, '\$id': row.$id})).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Conversation> createConversation({
    required String type,
    required String createdBy,
    String? name,
    List<String>? participantIds,
  }) async {
    final row = await _tablesDb.createRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'conversations',
      rowId: ID.unique(),
      permissions: [
        Permission.read(Role.any()),
        Permission.update(Role.user(createdBy)),
      ],
      data: {
        'type': type,
        'name': name,
        'created_by': createdBy,
        'message_seq_counter': 0,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      },
    );

    if (participantIds != null) {
      for (final userId in participantIds) {
        try {
          await updateConversationMembers(
            conversationId: row.$id,
            userId: userId,
            role: userId == createdBy ? 'admin' : 'member',
          );
        } catch (_) {}
      }
    }

    return Conversation.fromJson({...row.data, '\$id': row.$id});
  }

  Future<void> updateConversationLastMessage({
    required String conversationId,
    required String lastMessageText,
    required DateTime lastMessageAt,
    required int newSeq,
  }) async {
    await _tablesDb.updateRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'conversations',
      rowId: conversationId,
      data: {
        'last_message_text': lastMessageText,
        'last_message_at': lastMessageAt.toIso8601String(),
        'message_seq_counter': newSeq,
        'updated_at': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<List<Message>> getMessages({
    required String conversationId,
    int limit = 50,
    String? before,
  }) async {
    try {
      final queries = [
        Query.equal('conversation_id', conversationId),
        Query.orderDesc('sequence_number'),
        Query.limit(limit),
      ];
      if (before != null) {
        queries.add(Query.cursorAfter(before));
      }
      final result = await _tablesDb.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'messages',
        queries: queries,
      );
      return result.rows.map((row) => Message.fromJson({...row.data, '\$id': row.$id})).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Message> sendMessage({
    required String conversationId,
    required String senderId,
    required String content,
    required int sequenceNumber,
    String? replyTo,
  }) async {
    final now = DateTime.now();
    final row = await _tablesDb.createRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'messages',
      rowId: ID.unique(),
      permissions: [
        Permission.read(Role.any()),
        Permission.update(Role.user(senderId)),
      ],
      data: {
        'conversation_id': conversationId,
        'sender_id': senderId,
        'content': content,
        'content_type': 'text',
        'reply_to': replyTo,
        'sequence_number': sequenceNumber,
        'client_timestamp': now.toIso8601String(),
        'created_at': now.toIso8601String(),
      },
    );
    return Message.fromJson({...row.data, '\$id': row.$id});
  }

  Future<List<PresenceCircle>> getCircles(String userId) async {
    try {
      final result = await _tablesDb.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'circles',
        queries: [
          Query.equal('user_id', userId),
          Query.orderDesc('created_at'),
        ],
      );
      return result.rows.map((row) => PresenceCircle.fromJson({...row.data, '\$id': row.$id})).toList();
    } catch (e) {
      return [];
    }
  }

  Future<PresenceCircle> createCircle({
    required String userId,
    required String name,
    required String visibility,
  }) async {
    final row = await _tablesDb.createRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'circles',
      rowId: ID.unique(),
      permissions: [
        Permission.read(Role.user(userId)),
        Permission.update(Role.user(userId)),
        Permission.delete(Role.user(userId)),
      ],
      data: {
        'user_id': userId,
        'name': name,
        'visibility': visibility,
        'member_count': 0,
        'created_at': DateTime.now().toIso8601String(),
      },
    );
    return PresenceCircle.fromJson({...row.data, '\$id': row.$id});
  }

  Future<void> deleteCircle(String circleId) async {
    await _tablesDb.deleteRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'circles',
      rowId: circleId,
    );
  }

  Future<List<Map<String, dynamic>>> searchUsers(String query) async {
    if (query.isEmpty) return [];
    try {
      final result = await _tablesDb.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'users',
        queries: [
          Query.limit(100),
        ],
      );
      final q = query.toLowerCase();
      return result.rows
          .map((row) => {
                ...row.data,
                '\$id': row.$id,
              })
          .where((user) {
            final username = (user['username'] ?? '').toString().toLowerCase();
            final displayName = (user['display_name'] ?? '').toString().toLowerCase();
            return username.contains(q) || displayName.contains(q);
          })
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> editMessage(String messageId, String newContent) async {
    await _tablesDb.updateRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'messages',
      rowId: messageId,
      data: {
        'content': newContent,
        'edited_at': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<void> deleteMessage(String messageId) async {
    await _tablesDb.updateRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'messages',
      rowId: messageId,
      data: {
        'deleted_at': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<void> updateMessageReactions(String messageId, String reactions) async {
    await _tablesDb.updateRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'messages',
      rowId: messageId,
      data: {
        'reactions': reactions,
      },
    );
  }

  Future<void> updateConversationMembers({
    required String conversationId,
    required String userId,
    required String role,
  }) async {
    await _tablesDb.createRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'conversation_members',
      rowId: ID.unique(),
      permissions: [
        Permission.read(Role.user(userId)),
        Permission.update(Role.user(userId)),
      ],
      data: {
        'conversation_id': conversationId,
        'user_id': userId,
        'role': role,
        'muted': false,
        'last_read_seq': 0,
        'joined_at': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<void> updateUserProfile({
    required String userId,
    String? displayName,
    String? bio,
    String? statusMessage,
    String? avatarUrl,
  }) async {
    final data = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };
    if (displayName != null) data['display_name'] = displayName;
    if (bio != null) data['bio'] = bio;
    if (statusMessage != null) data['status_message'] = statusMessage;
    if (avatarUrl != null) data['avatar_url'] = avatarUrl;

    await _tablesDb.updateRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'users',
      rowId: userId,
      data: data,
    );
  }

  Future<void> markConversationRead({
    required String conversationId,
    required String userId,
    required int sequenceNumber,
  }) async {
    try {
      final result = await _tablesDb.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'conversation_members',
        queries: [
          Query.equal('conversation_id', conversationId),
          Query.equal('user_id', userId),
        ],
      );
      if (result.rows.isNotEmpty) {
        await _tablesDb.updateRow(
          databaseId: AppwriteConfig.databaseId,
          tableId: 'conversation_members',
          rowId: result.rows.first.$id,
          data: {
            'last_read_seq': sequenceNumber,
          },
        );
      }
    } catch (e) {
      // ignore
    }
  }
}
