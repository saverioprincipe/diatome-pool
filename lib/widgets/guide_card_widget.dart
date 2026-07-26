import 'package:flutter/material.dart';
import '../screens/water_control_guide_screen.dart';
import '../screens/maintenance_guide_screen.dart';
import '../models/scheduled_task.dart';
import '../theme/app_theme.dart';

class GuideCardWidget extends StatelessWidget {
  final TaskType taskType;

  const GuideCardWidget({super.key, required this.taskType});

  bool _isWaterControlTask(TaskType type) {
    return type == TaskType.phChlorineControl || type == TaskType.saltControl;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_isWaterControlTask(taskType)) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const WaterControlGuideScreen(),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const MaintenanceGuideScreen(),
            ),
          );
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFF0F4FA),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.softBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.auto_stories_rounded,
                color: AppColors.blue,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Guida operativa',
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Istruzioni, immagini e indicazioni operative',
                    style: TextStyle(
                      color: AppColors.secondary.withValues(alpha: 0.8),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.arrow_forward_rounded,
              color: AppColors.blue,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
