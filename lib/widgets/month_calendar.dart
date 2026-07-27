import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MonthCalendar extends StatelessWidget {
  final DateTime selectedDate;
  final DateTime displayMonth;
  final Function(DateTime) onDateSelected;
  final Function(int, int, int) hasTasksCallback; // year, month, day -> bool

  const MonthCalendar({
    super.key,
    required this.selectedDate,
    required this.displayMonth,
    required this.onDateSelected,
    required this.hasTasksCallback,
  });

  @override
  Widget build(BuildContext context) {
    final year = displayMonth.year;
    final month = displayMonth.month;

    // Get first day of month and number of days
    final firstDay = DateTime(year, month, 1);
    final lastDay = DateTime(year, month + 1, 0);
    final daysInMonth = lastDay.day;
    final startingWeekday = firstDay.weekday; // 1 = Monday, 7 = Sunday

    // Create grid
    final daysList = <int>[];

    // Add empty cells for days before the month starts
    for (int i = 1; i < startingWeekday; i++) {
      daysList.add(0);
    }

    // Add all days of the month
    for (int i = 1; i <= daysInMonth; i++) {
      daysList.add(i);
    }

    // Pad with empty cells to complete the last week
    while (daysList.length % 7 != 0) {
      daysList.add(0);
    }

    return Column(
      children: [
        // Weekday headers
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom']
                .map(
                  (day) => Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        // Day grid
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: daysList.map((day) {
            if (day == 0) {
              return const SizedBox.shrink();
            }

            final currentDate = DateTime(year, month, day);
            final isSelected =
                selectedDate.year == year &&
                selectedDate.month == month &&
                selectedDate.day == day;
            final hasTask = hasTasksCallback(year, month, day);

            return GestureDetector(
              onTap: () => onDateSelected(currentDate),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.blue : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? AppColors.blue : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: Text(
                        day.toString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isSelected ? Colors.white : AppColors.navy,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (hasTask && !isSelected)
                      Positioned(
                        bottom: 4,
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.sky,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
