import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth/auth_provider.dart';
import '../../services/appwrite/appwrite_service.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _showOnlineStatus = true;
  bool _readReceipts = true;
  bool _typingIndicators = true;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _buildProfileSection(context, authState),
          const Divider(),
          _buildPrivacySection(context, ref),
          const Divider(),
          _buildAccountSection(context, ref),
        ],
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context, AuthState authState) {
    final user = authState.user;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.primary,
            child: Text(
              (user?.name ?? 'U')[0].toUpperCase(),
              style: const TextStyle(
                fontSize: 30,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user?.name ?? 'User',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                user?.email ?? '',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacySection(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Privacy',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        SwitchListTile(
          title: const Text('Show Online Status'),
          subtitle: const Text('Let others see when you are online'),
          value: _showOnlineStatus,
          onChanged: (value) {
            setState(() => _showOnlineStatus = value);
            ref.read(authProvider.notifier).updateOnlineStatus(
              value ? 'online' : 'offline',
            );
          },
          activeThumbColor: AppColors.primary,
        ),
        SwitchListTile(
          title: const Text('Read Receipts'),
          subtitle: const Text('Show when you have read messages'),
          value: _readReceipts,
          onChanged: (value) {
            setState(() => _readReceipts = value);
            ref.read(authProvider.notifier).updatePrivacySetting(
              'read_receipts_enabled',
              value,
            );
          },
          activeThumbColor: AppColors.primary,
        ),
        SwitchListTile(
          title: const Text('Typing Indicators'),
          subtitle: const Text('Show when you are typing'),
          value: _typingIndicators,
          onChanged: (value) {
            setState(() => _typingIndicators = value);
            ref.read(authProvider.notifier).updatePrivacySetting(
              'typing_indicators_enabled',
              value,
            );
          },
          activeThumbColor: AppColors.primary,
        ),
      ],
    );
  }

  Widget _buildAccountSection(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Account',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        ListTile(
          title: const Text('Change Password'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            _showChangePasswordDialog(context);
          },
        ),
        ListTile(
          title: const Text(
            'Delete Account',
            style: TextStyle(color: AppColors.error),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.error,
          ),
          onTap: () {
            _showDeleteAccountDialog(context);
          },
        ),
        ListTile(
          title: const Text(
            'Sign Out',
            style: TextStyle(color: AppColors.error),
          ),
          leading: const Icon(
            Icons.logout,
            color: AppColors.error,
          ),
          onTap: () => _signOut(context, ref),
        ),
      ],
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final newPasswordController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Change Password'),
        content: TextField(
          controller: newPasswordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'New Password',
            hintText: 'Enter new password',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await AppwriteService.account.updatePassword(
                  password: newPasswordController.text,
                );
                if (context.mounted) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Password updated'),
                      backgroundColor: AppColors.online,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to update password'),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This will sign you out. To permanently delete your account, contact support.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await AppwriteService.account.deleteSessions();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to delete account'),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(authProvider.notifier).signOut();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to sign out'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}
