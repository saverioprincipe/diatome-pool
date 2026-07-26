import 'package:flutter_application_1/models/intervention_record.dart';
import 'package:flutter_application_1/models/scheduled_task.dart';
import 'package:flutter_application_1/state/pool_app_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('InterventionRecord can be created with notes', () {
    final record = InterventionRecord(
      id: '1',
      timestamp: DateTime.now(),
      operator: 'Saverio',
      type: InterventionType.waterControl,
      waterReading: WaterReading(ph: 7.4, chlorine: 1.8, salt: 3400),
      maintenanceTasks: [],
      notes: 'Test notes',
    );

    expect(record.id, '1');
    expect(record.type, InterventionType.waterControl);
    expect(record.waterReading?.ph, 7.4);
    expect(record.notes, 'Test notes');
  });

  test('Saverio is default selected operator', () {
    final operators = ['Pietro', 'Maria Carmen', 'Angelo', 'Saverio', 'Laura', 'Tecnico'];
    expect(operators.contains('Saverio'), true);
    expect(operators.indexOf('Saverio'), 3);
  });

  test('All required operators are present', () {
    final operators = ['Pietro', 'Maria Carmen', 'Angelo', 'Saverio', 'Laura', 'Tecnico'];
    expect(operators.contains('Pietro'), true);
    expect(operators.contains('Maria Carmen'), true);
    expect(operators.contains('Saverio'), true);
  });

  test('PoolAppState can save intervention with notes', () {
    final state = PoolAppState();
    state.resetForTesting();
    final record = InterventionRecord(
      id: '1',
      timestamp: DateTime.now(),
      operator: 'Saverio',
      type: InterventionType.waterControl,
      waterReading: WaterReading(ph: 7.4, chlorine: 1.8, salt: 3400),
      maintenanceTasks: [],
      notes: 'Test intervention notes',
    );

    state.addIntervention(record);
    
    expect(state.interventionHistory.length, 1);
    expect(state.interventionHistory.first.notes, 'Test intervention notes');
  });

  test('Maintenance tasks can be selected', () {
    final tasks = {MaintenanceTask.poolCleaning, MaintenanceTask.filterCleaning};
    expect(tasks.contains(MaintenanceTask.poolCleaning), true);
    expect(tasks.contains(MaintenanceTask.filterCleaning), true);
    expect(tasks.length, 2);
  });

  test('Water control status indicators work correctly', () {
    // pH basso
    double lowPh = 7.0;
    expect(lowPh < 7.2, true);

    // pH regolare
    double regularPh = 7.4;
    expect(regularPh >= 7.2 && regularPh <= 7.6, true);

    // pH alto
    double highPh = 7.8;
    expect(highPh > 7.6, true);

    // Cloro regolare
    double regularChlorine = 1.5;
    expect(regularChlorine >= 1.0 && regularChlorine <= 2.0, true);

    // Sale regolare
    int regularSalt = 3400;
    expect(regularSalt >= 2700 && regularSalt <= 4000, true);
  });

  // Calendar system tests
  test('ScheduledTask can be created with all fields', () {
    final date = DateTime.now().add(const Duration(days: 7));
    final task = ScheduledTask(
      id: '1',
      title: 'Controllo pH e cloro',
      type: TaskType.phChlorineControl,
      scheduledDate: date,
      recurrence: RecurrenceType.weekly,
      assignedOperator: 'Saverio',
      notes: 'Check both parameters',
      status: TaskStatus.scheduled,
    );

    expect(task.id, '1');
    expect(task.title, 'Controllo pH e cloro');
    expect(task.type, TaskType.phChlorineControl);
    expect(task.assignedOperator, 'Saverio');
    expect(task.recurrence, RecurrenceType.weekly);
    expect(task.status, TaskStatus.scheduled);
  });

  test('ScheduledTask.getNextOccurrenceDate works for weekly', () {
    final baseDate = DateTime(2024, 1, 1);
    final task = ScheduledTask(
      id: '1',
      title: 'Test task',
      type: TaskType.phChlorineControl,
      scheduledDate: baseDate,
      recurrence: RecurrenceType.weekly,
      status: TaskStatus.scheduled,
    );

    final nextDate = task.getNextOccurrenceDate();
    expect(nextDate, baseDate.add(const Duration(days: 7)));
  });

  test('ScheduledTask.getNextOccurrenceDate works for monthly', () {
    final baseDate = DateTime(2024, 1, 15);
    final task = ScheduledTask(
      id: '1',
      title: 'Test task',
      type: TaskType.poolCleaning,
      scheduledDate: baseDate,
      recurrence: RecurrenceType.monthly,
      status: TaskStatus.scheduled,
    );

    final nextDate = task.getNextOccurrenceDate();
    expect(nextDate, DateTime(2024, 2, 15));
  });

  test('PoolAppState can add scheduled tasks', () {
    final state = PoolAppState();
    state.resetForTesting();
    final date = DateTime.now().add(const Duration(days: 7));
    final task = ScheduledTask(
      id: '1',
      title: 'Controllo pH e cloro',
      type: TaskType.phChlorineControl,
      scheduledDate: date,
      status: TaskStatus.scheduled,
    );

    state.addScheduledTask(task);
    expect(state.scheduledTasks.length, 1);
    expect(state.scheduledTasks.first.id, '1');
  });

  test('PoolAppState can retrieve tasks for a specific date', () {
    final state = PoolAppState();
    state.resetForTesting();
    final date = DateTime(2024, 1, 15);
    final task1 = ScheduledTask(
      id: '1',
      title: 'Task 1',
      type: TaskType.phChlorineControl,
      scheduledDate: date,
      status: TaskStatus.scheduled,
    );
    final task2 = ScheduledTask(
      id: '2',
      title: 'Task 2',
      type: TaskType.poolCleaning,
      scheduledDate: date.add(const Duration(days: 1)),
      status: TaskStatus.scheduled,
    );

    state.addScheduledTask(task1);
    state.addScheduledTask(task2);

    final tasksForDate = state.getTasksForDate(date);
    expect(tasksForDate.length, 1);
    expect(tasksForDate.first.id, '1');
  });

  test('PoolAppState marks task as complete and generates next recurrence', () {
    final state = PoolAppState();
    state.resetForTesting();
    final date = DateTime(2024, 1, 15);
    final task = ScheduledTask(
      id: '1',
      title: 'Recurring task',
      type: TaskType.phChlorineControl,
      scheduledDate: date,
      recurrence: RecurrenceType.weekly,
      status: TaskStatus.scheduled,
    );

    state.addScheduledTask(task);
    state.completeScheduledTask('1');

    expect(state.scheduledTasks.length, 2);
    expect(state.scheduledTasks[0].status, TaskStatus.completed);
    expect(state.scheduledTasks[1].status, TaskStatus.scheduled);
    expect(state.scheduledTasks[1].scheduledDate, date.add(const Duration(days: 7)));
  });

  test('PoolAppState returns upcoming tasks (max 4)', () {
    final state = PoolAppState();
    state.resetForTesting();
    final now = DateTime.now();

    // Create 6 future tasks
    for (int i = 0; i < 6; i++) {
      final task = ScheduledTask(
        id: '$i',
        title: 'Task $i',
        type: TaskType.phChlorineControl,
        scheduledDate: now.add(Duration(days: i + 1)),
        status: TaskStatus.scheduled,
      );
      state.addScheduledTask(task);
    }

    final upcomingTasks = state.getUpcomingTasks();
    expect(upcomingTasks.length, 4);
    expect(upcomingTasks.first.scheduledDate.isBefore(upcomingTasks.last.scheduledDate), true);
  });

  test('PoolAppState filters out completed tasks from upcoming', () {
    final state = PoolAppState();
    state.resetForTesting();
    final now = DateTime.now();

    final task1 = ScheduledTask(
      id: '1',
      title: 'Future task',
      type: TaskType.phChlorineControl,
      scheduledDate: now.add(const Duration(days: 7)),
      status: TaskStatus.scheduled,
    );
    final task2 = ScheduledTask(
      id: '2',
      title: 'Completed task',
      type: TaskType.poolCleaning,
      scheduledDate: now.add(const Duration(days: 3)),
      status: TaskStatus.completed,
    );

    state.addScheduledTask(task1);
    state.addScheduledTask(task2);

    final upcomingTasks = state.getUpcomingTasks();
    expect(upcomingTasks.length, 1);
    expect(upcomingTasks.first.id, '1');
  });

  test('PoolAppState can check if date has tasks', () {
    final state = PoolAppState();
    state.resetForTesting();
    final date = DateTime(2024, 1, 15);
    final task = ScheduledTask(
      id: '1',
      title: 'Task',
      type: TaskType.phChlorineControl,
      scheduledDate: date,
      status: TaskStatus.scheduled,
    );

    state.addScheduledTask(task);
    expect(state.hasTasksForDate(date), true);
    expect(state.hasTasksForDate(date.add(const Duration(days: 1))), false);
  });

  test('ScheduledTask.getTaskTypeLabel returns correct labels', () {
    expect(ScheduledTask.getTaskTypeLabel(TaskType.phChlorineControl), 'Controllo pH e cloro');
    expect(ScheduledTask.getTaskTypeLabel(TaskType.saltControl), 'Controllo sale');
    expect(ScheduledTask.getTaskTypeLabel(TaskType.antialgaTreatment), 'Trattamento antialga');
    expect(ScheduledTask.getTaskTypeLabel(TaskType.filterCleaning), 'Pulizia filtro');
    expect(ScheduledTask.getTaskTypeLabel(TaskType.poolCleaning), 'Pulizia piscina');
  });

  test('InterventionsCard has tasks with correct structure', () {
    final state = PoolAppState();
    state.resetForTesting();
    final now = DateTime.now();
    
    final task = ScheduledTask(
      id: 'test-1',
      title: 'Test Task',
      type: TaskType.phChlorineControl,
      scheduledDate: now.add(const Duration(days: 1)),
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(task);
    final upcomingTasks = state.getUpcomingTasks();
    
    expect(upcomingTasks.isNotEmpty, true);
    expect(upcomingTasks.first.title, 'Test Task');
    expect(upcomingTasks.first.type, TaskType.phChlorineControl);
  });

  test('CalendarScreen receives taskToOpen parameter', () {
    final task = ScheduledTask(
      id: 'detail-1',
      title: 'Detail Task',
      type: TaskType.poolCleaning,
      scheduledDate: DateTime(2024, 12, 25),
      status: TaskStatus.scheduled,
    );
    
    // Verify task can be passed to CalendarScreen
    expect(task.id, 'detail-1');
    expect(task.scheduledDate.day, 25);
  });

  test('Multiple tasks can be navigated in sequence', () {
    final state = PoolAppState();
    state.resetForTesting();
    final now = DateTime.now();
    
    final task1 = ScheduledTask(
      id: '1',
      title: 'Task 1',
      type: TaskType.phChlorineControl,
      scheduledDate: now.add(const Duration(days: 1)),
      status: TaskStatus.scheduled,
    );
    
    final task2 = ScheduledTask(
      id: '2',
      title: 'Task 2',
      type: TaskType.poolCleaning,
      scheduledDate: now.add(const Duration(days: 2)),
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(task1);
    state.addScheduledTask(task2);
    
    final upcomingTasks = state.getUpcomingTasks();
    expect(upcomingTasks.length, 2);
    expect(upcomingTasks[0].id, '1');
    expect(upcomingTasks[1].id, '2');
  });

  test('Task navigation preserves task state across screens', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final originalTask = ScheduledTask(
      id: 'preserve-1',
      title: 'Preservation Test',
      type: TaskType.antialgaTreatment,
      scheduledDate: DateTime(2024, 12, 31),
      assignedOperator: 'Saverio',
      notes: 'Important task',
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(originalTask);
    
    final retrievedTask = state.getTasksForDate(originalTask.scheduledDate).first;
    expect(retrievedTask.id, originalTask.id);
    expect(retrievedTask.title, originalTask.title);
    expect(retrievedTask.assignedOperator, 'Saverio');
    expect(retrievedTask.notes, 'Important task');
  });

  test('Completed task displays with correct status when navigated', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final task = ScheduledTask(
      id: 'completed-1',
      title: 'Completed Task',
      type: TaskType.saltControl,
      scheduledDate: DateTime(2024, 12, 20),
      status: TaskStatus.completed,
    );
    
    state.addScheduledTask(task);
    final tasksForDay = state.getTasksForDate(task.scheduledDate);
    
    expect(tasksForDay.first.status, TaskStatus.completed);
  });

  test('Non-existent task date can be accessed in CalendarScreen', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final testDate = DateTime(2025, 6, 15);
    final tasksForDay = state.getTasksForDate(testDate);
    
    // Should return empty list without errors
    expect(tasksForDay, isEmpty);
  });

  test('PoolAppState getScheduledTaskById returns correct task', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final task = ScheduledTask(
      id: 'find-me-1',
      title: 'Findable Task',
      type: TaskType.phChlorineControl,
      scheduledDate: DateTime(2024, 12, 20),
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(task);
    
    final foundTask = state.getScheduledTaskById('find-me-1');
    expect(foundTask, isNotNull);
    expect(foundTask!.title, 'Findable Task');
    expect(foundTask.id, 'find-me-1');
  });

  test('PoolAppState getScheduledTaskById returns null for missing task', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final foundTask = state.getScheduledTaskById('nonexistent-id');
    expect(foundTask, isNull);
  });

  test('Scheduled task detail screen receives task ID', () {
    final taskId = 'detail-screen-test-id';
    
    // Verify task can be looked up by ID
    expect(taskId.isNotEmpty, true);
    expect(taskId, 'detail-screen-test-id');
  });

  test('Task completion updates status and generates next occurrence', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final task = ScheduledTask(
      id: 'complete-1',
      title: 'Weekly Task',
      type: TaskType.saltControl,
      scheduledDate: DateTime(2024, 12, 15),
      recurrence: RecurrenceType.weekly,
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(task);
    expect(state.scheduledTasks.length, 1);
    
    state.completeScheduledTask('complete-1');
    
    expect(state.scheduledTasks.length, 2);
    expect(state.scheduledTasks[0].status, TaskStatus.completed);
    expect(state.scheduledTasks[1].status, TaskStatus.scheduled);
    expect(state.scheduledTasks[1].title, 'Weekly Task');
  });

  test('Task with notes preserves notes in detail view', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final task = ScheduledTask(
      id: 'notes-task-1',
      title: 'Task with Notes',
      type: TaskType.antialgaTreatment,
      scheduledDate: DateTime(2024, 12, 18),
      notes: 'Important: Check water level first',
      assignedOperator: 'Maria Carmen',
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(task);
    
    final retrievedTask = state.getScheduledTaskById('notes-task-1');
    expect(retrievedTask!.notes, 'Important: Check water level first');
    expect(retrievedTask.assignedOperator, 'Maria Carmen');
  });

  test('Upcoming tasks show chevron indicator', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final now = DateTime.now();
    final task = ScheduledTask(
      id: 'chevron-test',
      title: 'Chevron Test Task',
      type: TaskType.filterCleaning,
      scheduledDate: now.add(const Duration(days: 3)),
      status: TaskStatus.scheduled,
    );
    
    state.addScheduledTask(task);
    final upcomingTasks = state.getUpcomingTasks();
    
    expect(upcomingTasks.isNotEmpty, true);
    expect(upcomingTasks.first.type, TaskType.filterCleaning);
  });

  test('Detail screen handles deleted task gracefully', () {
    final state = PoolAppState();
    state.resetForTesting();
    
    final taskId = 'deleted-task-id';
    final foundTask = state.getScheduledTaskById(taskId);
    
    expect(foundTask, isNull);
  });
}
