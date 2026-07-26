import 'package:flutter_application_1/models/intervention_record.dart';
import 'package:flutter_application_1/state/pool_app_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('InterventionRecord can be created', () {
    final record = InterventionRecord(
      id: '1',
      timestamp: DateTime.now(),
      operator: 'Test',
      type: InterventionType.waterControl,
      waterReading: WaterReading(ph: 7.4, chlorine: 1.8, salt: 3400),
      maintenanceTasks: [],
    );

    expect(record.id, '1');
    expect(record.type, InterventionType.waterControl);
    expect(record.waterReading?.ph, 7.4);
  });

  test('PoolAppState initializes with default values', () {
    final state = PoolAppState();
    
    expect(state.currentPh, 7.4);
    expect(state.currentChlorine, 1.8);
    expect(state.currentSalt, 3400);
    expect(state.interventionHistory.isEmpty, true);
  });

  test('PoolAppState can add intervention records', () {
    final state = PoolAppState();
    final record = InterventionRecord(
      id: '1',
      timestamp: DateTime.now(),
      operator: 'Test',
      type: InterventionType.maintenance,
      maintenanceTasks: [MaintenanceTask.poolCleaning],
    );

    state.addIntervention(record);
    
    expect(state.interventionHistory.length, 1);
    expect(state.interventionHistory.first.id, '1');
  });
}
