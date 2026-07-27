import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../models/scheduled_task.dart';
import '../models/app_notification.dart';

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
    _notifications.clear();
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

  // Notifications
  final List<AppNotification> _notifications = [];

  // Getters
  double get currentPh => _currentPh;
  double get currentChlorine => _currentChlorine;
  int get currentSalt => _currentSalt;
  DateTime? get lastUpdateTime => _lastUpdateTime;
  List<InterventionRecord> get interventionHistory =>
      List.unmodifiable(_interventionHistory);
  List<ScheduledTask> get scheduledTasks => List.unmodifiable(_scheduledTasks);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadActiveNotificationsCount {
    return _notifications.where((n) => n.isActive && !n.isRead).length;
  }

  // Get upcoming tasks (next 4, excluding completed)
  List<ScheduledTask> getUpcomingTasks() {
    final now = DateTime.now();
    final tasks =
        _scheduledTasks
            .where(
              (task) =>
                  task.status != TaskStatus.completed &&
                  task.scheduledDate.isAfter(
                    DateTime(now.year, now.month, now.day),
                  ),
            )
            .toList()
          ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));

    // Return max 4 tasks
    return tasks.length > 4 ? tasks.sublist(0, 4) : tasks;
  }

  // Get tasks for a specific day
  List<ScheduledTask> getTasksForDate(DateTime date) {
    return _scheduledTasks
        .where(
          (task) =>
              task.scheduledDate.year == date.year &&
              task.scheduledDate.month == date.month &&
              task.scheduledDate.day == date.day,
        )
        .toList();
  }

  // Check if a date has any tasks
  bool hasTasksForDate(DateTime date) {
    return _scheduledTasks.any(
      (task) =>
          task.scheduledDate.year == date.year &&
          task.scheduledDate.month == date.month &&
          task.scheduledDate.day == date.day,
    );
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

  // History filtering methods
  List<InterventionRecord> getRecordsLast90Days() {
    final now = DateTime.now();
    final ninetyDaysAgo = now.subtract(const Duration(days: 90));
    return _interventionHistory
        .where((record) => record.timestamp.isAfter(ninetyDaysAgo))
        .toList();
  }

  List<InterventionRecord> getRecordsByFilter({
    InterventionType? type,
    String? operator,
    bool onlyWithNotes = false,
  }) {
    final last90Days = getRecordsLast90Days();

    var filtered = last90Days.where((record) {
      if (type != null && record.type != type) return false;
      if (operator != null && record.operator != operator) return false;
      if (onlyWithNotes && (record.notes == null || record.notes!.isEmpty)) {
        return false;
      }
      return true;
    }).toList();

    return filtered;
  }

  int getWaterControlsLast30Days() {
    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));
    return _interventionHistory
        .where(
          (record) =>
              record.type == InterventionType.waterControl &&
              record.timestamp.isAfter(thirtyDaysAgo),
        )
        .length;
  }

  int getMaintenancesLast30Days() {
    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));
    return _interventionHistory
        .where(
          (record) =>
              record.type == InterventionType.maintenance &&
              record.timestamp.isAfter(thirtyDaysAgo),
        )
        .length;
  }

  DateTime? getLastActivityDate() {
    if (_interventionHistory.isEmpty) return null;
    return _interventionHistory.first.timestamp;
  }

  List<String> getAllOperators() {
    final operators = <String>{};
    for (final record in _interventionHistory) {
      operators.add(record.operator);
    }
    return operators.toList()..sort();
  }

  // Notification management
  void _addNotification(AppNotification notification) {
    _notifications.add(notification);
    notifyListeners();
  }

  void markNotificationAsRead(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void closeNotification(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isActive: false);
      notifyListeners();
    }
  }

  // Check if a notification with the same unique key already exists and is active
  bool _hasActiveNotification(String uniqueKey) {
    return _notifications.any((n) => n.id == uniqueKey && n.isActive);
  }

  // Create pH low notification if pH < 7.2
  void checkAndCreateLowPhNotification(double ph) {
    if (ph < 7.2) {
      final notificationId = 'low-ph';
      if (!_hasActiveNotification(notificationId)) {
        _addNotification(
          AppNotification(
            id: notificationId,
            type: NotificationType.lowPh,
            title: 'pH basso',
            message: 'È necessario un intervento manuale.',
            timestamp: DateTime.now(),
            priority: NotificationPriority.urgente,
            isRead: false,
            isActive: true,
          ),
        );
      }
    } else {
      // Close low pH notification if pH is normal
      closeNotification('low-ph');
    }
  }

  // Create tanica terminata notification
  void createTanicaTerminataNotification() {
    final notificationId = 'tanica-terminata';
    if (!_hasActiveNotification(notificationId)) {
      _addNotification(
        AppNotification(
          id: notificationId,
          type: NotificationType.tanicaTerminata,
          title: 'Tanica pH− terminata',
          message: 'Sostituisci la tanica.',
          timestamp: DateTime.now(),
          priority: NotificationPriority.urgente,
          isRead: false,
          isActive: true,
        ),
      );
    }
  }

  // Close tanica terminata notification
  void closeTanicaTerminataNotification() {
    closeNotification('tanica-terminata');
  }

  // Check and create critical chlorine notification
  void checkAndCreateCriticalChlorineNotification(double chlorine) {
    // Too low
    if (chlorine < 1.0) {
      final notificationId = 'chlorine-too-low';
      if (!_hasActiveNotification(notificationId)) {
        _addNotification(
          AppNotification(
            id: notificationId,
            type: NotificationType.cloricoParaBasso,
            title: 'Cloro critico',
            message: 'È necessario un intervento manuale.',
            timestamp: DateTime.now(),
            priority: NotificationPriority.urgente,
            isRead: false,
            isActive: true,
          ),
        );
      }
    } else {
      closeNotification('chlorine-too-low');
    }

    // Too high
    if (chlorine > 4.0) {
      final notificationId = 'chlorine-too-high';
      if (!_hasActiveNotification(notificationId)) {
        _addNotification(
          AppNotification(
            id: notificationId,
            type: NotificationType.cloricoParaAlto,
            title: 'Cloro critico',
            message: 'È necessario un intervento manuale.',
            timestamp: DateTime.now(),
            priority: NotificationPriority.urgente,
            isRead: false,
            isActive: true,
          ),
        );
      }
    } else {
      closeNotification('chlorine-too-high');
    }
  }

  // Check for overdue tasks (only one day after deadline, not every day)
  void checkAndCreateOverdueTaskNotification() {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    // Find important tasks that were due yesterday and still not completed
    for (final task in _scheduledTasks) {
      if (task.status != TaskStatus.completed &&
          task.scheduledDate.year == yesterday.year &&
          task.scheduledDate.month == yesterday.month &&
          task.scheduledDate.day == yesterday.day) {
        final notificationId = 'overdue-${task.id}';
        if (!_hasActiveNotification(notificationId)) {
          _addNotification(
            AppNotification(
              id: notificationId,
              type: NotificationType.interventoInRitardo,
              title: 'Intervento in ritardo',
              message: task.title,
              timestamp: DateTime.now(),
              priority: NotificationPriority.normale,
              isRead: false,
              isActive: true,
              relatedScheduledTaskId: task.id,
            ),
          );
        }
      }
    }
  }

  // Close overdue notification when task is completed
  void closeOverdueNotification(String taskId) {
    closeNotification('overdue-$taskId');
  }

  List<AppNotification> getActiveNotifications() {
    return _notifications.where((n) => n.isActive).toList();
  }

  List<AppNotification> getResolvedNotifications() {
    return _notifications.where((n) => !n.isActive).toList();
  }
}
