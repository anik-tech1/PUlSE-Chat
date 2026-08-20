import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'local/hive_adapters.dart';
import 'services/appwrite/appwrite_service.dart';
import 'services/local/offline_cache_service.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppwriteService.init();

  try {
    await HiveAdapters.init();
  } catch (e) {
    debugPrint('Hive init error: $e');
  }

  try {
    await OfflineCacheService().init();
  } catch (e) {
    debugPrint('Offline cache init error: $e');
  }

  bool isLoggedIn = false;
  try {
    await AppwriteService.account.get();
    isLoggedIn = true;
  } catch (e) {
    isLoggedIn = false;
  }

  runApp(
    ProviderScope(
      child: PulseApp(isLoggedIn: isLoggedIn),
    ),
  );
}

class PulseApp extends StatelessWidget {
  final bool isLoggedIn;

  const PulseApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pulse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
    );
  }
}
