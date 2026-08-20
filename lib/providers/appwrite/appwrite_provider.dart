import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/auth/auth_service.dart';
import '../../services/database/database_service.dart';
import '../../services/realtime/realtime_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService();
});

final realtimeServiceProvider = Provider<RealtimeService>((ref) {
  return RealtimeService();
});
