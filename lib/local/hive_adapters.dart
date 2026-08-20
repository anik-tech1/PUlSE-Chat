import 'package:hive_flutter/hive_flutter.dart';
import 'cached_message.dart';
import 'reply_metrics.dart';

class HiveAdapters {
  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(CachedMessageAdapter());
    Hive.registerAdapter(ReplyMetricsAdapter());

    await Hive.openBox<CachedMessage>('cached_messages');
    await Hive.openBox<ReplyMetrics>('reply_metrics');
    await Hive.openBox('settings');
  }
}
