enum TaskType {
  phChlorineControl,
  saltControl,
  antialgaTreatment,
  prefilterCleaning,
  filterCleaning,
  poolCleaning,
  phTankControl,
  phTankReplacement,
  other,
}

enum RecurrenceType {
  none,
  weekly,
  biweekly,
  monthly,
  custom,
}

enum TaskStatus {
  scheduled,
  completed,
  overdue,
}

class ScheduledTask {
  final String id;
  final String title;
  final TaskType type;
  final DateTime scheduledDate;
  final RecurrenceType recurrence;
  final int? customDaysInterval; // For custom recurrence
  final String? assignedOperator;
  final String? notes;
  final TaskStatus status;
  final DateTime? completedDate;

  ScheduledTask({
    required this.id,
    required this.title,
    required this.type,
    required this.scheduledDate,
    this.recurrence = RecurrenceType.none,
    this.customDaysInterval,
    this.assignedOperator,
    this.notes,
    this.status = TaskStatus.scheduled,
    this.completedDate,
  });

  // Create a copy with modifications
  ScheduledTask copyWith({
    String? id,
    String? title,
    TaskType? type,
    DateTime? scheduledDate,
    RecurrenceType? recurrence,
    int? customDaysInterval,
    String? assignedOperator,
    String? notes,
    TaskStatus? status,
    DateTime? completedDate,
  }) {
    return ScheduledTask(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      recurrence: recurrence ?? this.recurrence,
      customDaysInterval: customDaysInterval ?? this.customDaysInterval,
      assignedOperator: assignedOperator ?? this.assignedOperator,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      completedDate: completedDate ?? this.completedDate,
    );
  }

  // Get the next occurrence date for recurring tasks
  DateTime? getNextOccurrenceDate() {
    if (recurrence == RecurrenceType.none) return null;

    switch (recurrence) {
      case RecurrenceType.weekly:
        return scheduledDate.add(const Duration(days: 7));
      case RecurrenceType.biweekly:
        return scheduledDate.add(const Duration(days: 14));
      case RecurrenceType.monthly:
        return DateTime(
          scheduledDate.year,
          scheduledDate.month + 1,
          scheduledDate.day,
        );
      case RecurrenceType.custom:
        if (customDaysInterval != null) {
          return scheduledDate.add(Duration(days: customDaysInterval!));
        }
        return null;
      case RecurrenceType.none:
        return null;
    }
  }

  static String getTaskTypeLabel(TaskType type) {
    switch (type) {
      case TaskType.phChlorineControl:
        return 'Controllo pH e cloro';
      case TaskType.saltControl:
        return 'Controllo sale';
      case TaskType.antialgaTreatment:
        return 'Trattamento antialga';
      case TaskType.prefilterCleaning:
        return 'Pulizia prefiltro';
      case TaskType.filterCleaning:
        return 'Pulizia filtro';
      case TaskType.poolCleaning:
        return 'Pulizia piscina';
      case TaskType.phTankControl:
        return 'Controllo tanica pH−';
      case TaskType.phTankReplacement:
        return 'Sostituzione tanica pH−';
      case TaskType.other:
        return 'Altro';
    }
  }
}
