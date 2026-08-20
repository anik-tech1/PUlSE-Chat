import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum ReplyProbability { likely, may, unlikely }

class ReplyProbabilityBadge extends StatelessWidget {
  final ReplyProbability probability;

  const ReplyProbabilityBadge({
    super.key,
    required this.probability,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: _getColor().withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getIcon(),
            size: 12,
            color: _getColor(),
          ),
          const SizedBox(width: 4),
          Text(
            _getText(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: _getColor(),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColor() {
    switch (probability) {
      case ReplyProbability.likely:
        return AppColors.online;
      case ReplyProbability.may:
        return AppColors.away;
      case ReplyProbability.unlikely:
        return AppColors.offline;
    }
  }

  IconData _getIcon() {
    switch (probability) {
      case ReplyProbability.likely:
        return Icons.trending_up;
      case ReplyProbability.may:
        return Icons.trending_flat;
      case ReplyProbability.unlikely:
        return Icons.trending_down;
    }
  }

  String _getText() {
    switch (probability) {
      case ReplyProbability.likely:
        return 'Likely';
      case ReplyProbability.may:
        return 'May reply';
      case ReplyProbability.unlikely:
        return 'Unlikely';
    }
  }
}
