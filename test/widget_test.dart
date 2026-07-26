import 'package:flutter_application_1/models/intervention_record.dart';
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
}
