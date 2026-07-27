import 'package:flutter/material.dart';
import '../models/scheduled_task.dart';
import '../theme/app_theme.dart';

class ScheduledTaskCard extends StatelessWidget {
  final ScheduledTask task;
  final VoidCallback onTap;

  const ScheduledTaskCard({super.key, required this.task, required this.onTap});

  Color _getStatusColor() {
    switch (task.status) {
      case TaskStatus.scheduled:
        return AppColors.sky;
      case TaskStatus.completed:
        return AppColors.success;
      case TaskStatus.overdue:
        return const Color(0xFFD97706); // Tenue orange
    }
  }

  String _getStatusLabel() {
    switch (task.status) {
      case TaskStatus.scheduled:
        return 'Programmata';
      case TaskStatus.completed:
        return 'Completata';
      case TaskStatus.overdue:
        return 'In ritardo';
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final dateStr =
        '${task.scheduledDate.day}/${task.scheduledDate.month}/${task.scheduledDate.year}';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _getStatusLabel(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              dateStr,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.secondary),
            ),
            if (task.assignedOperator != null) ...[
              const SizedBox(height: 4),
              Text(
                'Assegnato a: ${task.assignedOperator}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.secondary,
                  fontSize: 11,
                ),
              ),
            ],
            if (task.notes != null && task.notes!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                task.notes!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.secondary,
                  fontSize: 11,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
