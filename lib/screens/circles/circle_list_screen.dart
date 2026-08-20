import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/typing/typing_provider.dart';

class CircleListScreen extends ConsumerStatefulWidget {
  const CircleListScreen({super.key});

  @override
  ConsumerState<CircleListScreen> createState() => _CircleListScreenState();
}

class _CircleListScreenState extends ConsumerState<CircleListScreen> {
  @override
  Widget build(BuildContext context) {
    final circlesState = ref.watch(circlesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Presence Circles'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showCreateDialog(context),
          ),
        ],
      ),
      body: circlesState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : circlesState.circles.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.circle_outlined,
                        size: 64,
                        color: AppColors.textHint,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No circles yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Create circles to control who sees your online status',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textHint,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: circlesState.circles.length,
                  itemBuilder: (context, index) {
                    final circle = circlesState.circles[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                        child: Text(
                          circle.name[0].toUpperCase(),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      title: Text(
                        circle.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        '${circle.visibility} - ${circle.memberCount} members',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: AppColors.error),
                        onPressed: () {
                          ref.read(circlesProvider.notifier).deleteCircle(circle.id);
                        },
                      ),
                    );
                  },
                ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    final nameController = TextEditingController();
    String selectedVisibility = 'limited';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Create Circle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: 'Circle name',
                  labelText: 'Name',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: selectedVisibility,
                decoration: const InputDecoration(
                  labelText: 'Visibility',
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'full',
                    child: Text('Full - Show everything'),
                  ),
                  DropdownMenuItem(
                    value: 'limited',
                    child: Text('Limited - Show online status only'),
                  ),
                  DropdownMenuItem(
                    value: 'hidden',
                    child: Text('Hidden - Appear offline'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() {
                      selectedVisibility = value;
                    });
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                if (name.isNotEmpty) {
                  ref.read(circlesProvider.notifier).createCircle(
                    name: name,
                    visibility: selectedVisibility,
                  );
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }
}
