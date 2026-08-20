import 'package:appwrite/appwrite.dart';
import '../appwrite/appwrite_service.dart';
import '../../core/constants/appwrite_config.dart';

class PresenceService {
  final _tablesDb = AppwriteService.tablesDb;

  Future<void> setOnline(String userId) async {
    await _updateStatus(userId, 'online');
  }

  Future<void> setOffline(String userId) async {
    await _updateStatus(userId, 'offline');
  }

  Future<void> setAway(String userId) async {
    await _updateStatus(userId, 'away');
  }

  Future<void> _updateStatus(String userId, String status) async {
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

  Future<Map<String, String>> getOnlineStatuses(List<String> userIds) async {
    final statuses = <String, String>{};
    try {
      for (final userId in userIds) {
        final result = await _tablesDb.listRows(
          databaseId: AppwriteConfig.databaseId,
          tableId: 'users',
          queries: [
            Query.equal('\$id', userId),
          ],
        );
        if (result.rows.isNotEmpty) {
          statuses[userId] = result.rows.first.data['status'] ?? 'offline';
        }
      }
    } catch (e) {
      // ignore
    }
    return statuses;
  }
}
