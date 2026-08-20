import '../appwrite/appwrite_service.dart';
import '../../core/constants/appwrite_config.dart';

class PushService {
  Future<void> registerFCMToken({
    required String userId,
    required String fcmToken,
  }) async {
    try {
      await AppwriteService.tablesDb.updateRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'users',
        rowId: userId,
        data: {
          'fcm_token': fcmToken,
          'updated_at': DateTime.now().toIso8601String(),
        },
      );
    } catch (e) {
      // ignore
    }
  }

  Future<void> removeFCMToken(String userId) async {
    try {
      await AppwriteService.tablesDb.updateRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: 'users',
        rowId: userId,
        data: {
          'fcm_token': null,
          'updated_at': DateTime.now().toIso8601String(),
        },
      );
    } catch (e) {
      // ignore
    }
  }
}
