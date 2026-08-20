import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum PresenceStatus { online, away, offline }

class StatusDot extends StatelessWidget {
  final PresenceStatus status;
  final double size;

  const StatusDot({
    super.key,
    required this.status,
    this.size = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _getStatusColor(),
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.surface,
          width: 2,
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case PresenceStatus.online:
        return AppColors.online;
      case PresenceStatus.away:
        return AppColors.away;
      case PresenceStatus.offline:
        return AppColors.offline;
    }
  }
}
