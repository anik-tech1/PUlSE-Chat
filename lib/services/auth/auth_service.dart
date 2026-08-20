import 'package:appwrite/models.dart' as models;
import 'package:appwrite/appwrite.dart';
import '../appwrite/appwrite_service.dart';
import '../../core/constants/appwrite_config.dart';

class AuthService {
  final _account = AppwriteService.account;
  final _tablesDb = AppwriteService.tablesDb;

  Future<models.User> getCurrentUser() async {
    return await _account.get();
  }

  Future<models.Session> createEmailPasswordSession({
    required String email,
    required String password,
  }) async {
    return await _account.createEmailPasswordSession(
      email: email,
      password: password,
    );
  }

  Future<void> deleteSessions() async {
    await _account.deleteSessions();
  }

  Future<void> deleteSession({required String sessionId}) async {
    await _account.deleteSession(sessionId: sessionId);
  }

  Future<models.User> createAccount({
    required String email,
    required String password,
    required String name,
  }) async {
    return await _account.create(
      userId: ID.unique(),
      email: email,
      password: password,
      name: name,
    );
  }

  Future<void> createUserProfile({
    required String userId,
    required String username,
    required String displayName,
  }) async {
    await _tablesDb.createRow(
      databaseId: AppwriteConfig.databaseId,
      tableId: 'users',
      rowId: userId,
      permissions: [
        Permission.read(Role.any()),
        Permission.update(Role.user(userId)),
      ],
      data: {
        'username': username.toLowerCase(),
        'display_name': displayName,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<void> updateOnlineStatus(String userId, String status) async {
    try {
      await _tablesDb.updateRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'users',
        rowId: userId,
        data: {
          'status': status,
          'last_active_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        },
      );
    } catch (e) {
      // ignore
    }
  }

  Future<void> updatePrivacySetting(String userId, String field, bool value) async {
    try {
      await _tablesDb.updateRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'users',
        rowId: userId,
        data: {
          field: value,
          'updated_at': DateTime.now().toIso8601String(),
        },
      );
    } catch (e) {
      // ignore
    }
  }
}
