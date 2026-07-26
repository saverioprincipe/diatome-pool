import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../models/scheduled_task.dart';

class PoolAppState extends ChangeNotifier {
  static final PoolAppState _instance = PoolAppState._internal();

  factory PoolAppState() {
    return _instance;
  }

  PoolAppState._internal();

  // Test helper - resets state for testing
  void resetForTesting() {
    _currentPh = 7.4;
    _currentChlorine = 1.8;
    _currentSalt = 3400;
    _lastUpdateTime = null;
    _interventionHistory.clear();
    _scheduledTasks.clear();
  }

  // Current pool status
  double _currentPh = 7.4;
  double _currentChlorine = 1.8;
  int _currentSalt = 3400;
  DateTime? _lastUpdateTime;

  // History
  final List<InterventionRecord> _interventionHistory = [];

  // Scheduled tasks
  final List<ScheduledTask> _scheduledTasks = [];

  // Getters
  double get currentPh => _currentPh;
  double get currentChlorine => _currentChlorine;
  int get currentSalt => _currentSalt;
  DateTime? get lastUpdateTime => _lastUpdateTime;
  List<InterventionRecord> get interventionHistory => List.unmodifiable(_interventionHistory);
  List<ScheduledTask> get scheduledTasks => List.unmodifiable(_scheduledTasks);

  // Get upcoming tasks (next 4, excluding completed)
  List<ScheduledTask> getUpcomingTasks() {
    final now = DateTime.now();
    final tasks = _scheduledTasks
        .where((task) =>
            task.status != TaskStatus.completed &&
            task.scheduledDate.isAfter(DateTime(now.year, now.month, now.day)))
        .toList()
        ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));
    
    // Return max 4 tasks
    return tasks.length > 4 ? tasks.sublist(0, 4) : tasks;
  }

  // Get tasks for a specific day
  List<ScheduledTask> getTasksForDate(DateTime date) {
    return _scheduledTasks
        .where((task) =>
            task.scheduledDate.year == date.year &&
            task.scheduledDate.month == date.month &&
            task.scheduledDate.day == date.day)
        .toList();
  }

  // Check if a date has any tasks
  bool hasTasksForDate(DateTime date) {
    return _scheduledTasks.any((task) =>
        task.scheduledDate.year == date.year &&
        task.scheduledDate.month == date.month &&
        task.scheduledDate.day == date.day);
  }

  // Get a scheduled task by ID
  ScheduledTask? getScheduledTaskById(String taskId) {
    try {
      return _scheduledTasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }

  // Methods
  void updatePoolStatus(double ph, double chlorine, int salt) {
    _currentPh = ph;
    _currentChlorine = chlorine;
    _currentSalt = salt;
    _lastUpdateTime = DateTime.now();
    notifyListeners();
  }

  void addIntervention(InterventionRecord record) {
    _interventionHistory.insert(0, record);
    
    // Update pool status if it's a water control
    if (record.waterReading != null) {
      _currentPh = record.waterReading!.ph;
      _currentChlorine = record.waterReading!.chlorine;
      _currentSalt = record.waterReading!.salt;
      _lastUpdateTime = record.timestamp;
    }
    
    notifyListeners();
  }

  String getLastActivityDescription() {
    if (_interventionHistory.isEmpty) {
      return 'Nessuna attività registrata';
    }
    final lastRecord = _interventionHistory.first;
    if (lastRecord.type == InterventionType.waterControl) {
      return 'Controllo acqua · ${lastRecord.operator}';
    } else {
      final taskNames = lastRecord.maintenanceTasks
          .map((task) => _getTaskName(task))
          .join(', ');
      return '$taskNames · ${lastRecord.operator}';
    }
  }

  String _getTaskName(MaintenanceTask task) {
    switch (task) {
      case MaintenanceTask.antialgaeTreatment:
        return 'Trattamento antialga';
      case MaintenanceTask.prefilteCleaning:
        return 'Pulizia prefiltro';
      case MaintenanceTask.filterCleaning:
        return 'Pulizia filtro';
      case MaintenanceTask.poolCleaning:
        return 'Pulizia piscina';
      case MaintenanceTask.phMinusTankControl:
        return 'Controllo tanica pH−';
      case MaintenanceTask.phMinusTankReplacement:
        return 'Sostituzione tanica pH−';
      case MaintenanceTask.other:
        return 'Altro';
    }
  }

  // Scheduled tasks methods
  void addScheduledTask(ScheduledTask task) {
    _scheduledTasks.add(task);
    notifyListeners();
  }

  void updateScheduledTask(ScheduledTask task) {
    final index = _scheduledTasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _scheduledTasks[index] = task;
      notifyListeners();
    }
  }

  void deleteScheduledTask(String taskId) {
    _scheduledTasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
  }

  void completeScheduledTask(String taskId) {
    final index = _scheduledTasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      final task = _scheduledTasks[index];
      final completedTask = task.copyWith(
        status: TaskStatus.completed,
        completedDate: DateTime.now(),
      );
      _scheduledTasks[index] = completedTask;

      // Generate next occurrence if recurring
      if (task.recurrence != RecurrenceType.none) {
        final nextDate = task.getNextOccurrenceDate();
        if (nextDate != null) {
          final nextTask = ScheduledTask(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: task.title,
            type: task.type,
            scheduledDate: nextDate,
            recurrence: task.recurrence,
            customDaysInterval: task.customDaysInterval,
            assignedOperator: task.assignedOperator,
            notes: task.notes,
            status: TaskStatus.scheduled,
          );
          _scheduledTasks.add(nextTask);
        }
      }

      notifyListeners();
    }
  }
}
