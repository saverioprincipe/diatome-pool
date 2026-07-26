class WaterReading {
  final double ph;
  final double chlorine;
  final int salt;

  WaterReading({
    required this.ph,
    required this.chlorine,
    required this.salt,
  });
}

class InterventionRecord {
  final String id;
  final DateTime timestamp;
  final String operator;
  final InterventionType type;
  final WaterReading? waterReading;
  final List<MaintenanceTask> maintenanceTasks;
  final String? notes;

  InterventionRecord({
    required this.id,
    required this.timestamp,
    required this.operator,
    required this.type,
    this.waterReading,
    required this.maintenanceTasks,
    this.notes,
  });
}

enum InterventionType {
  waterControl,
  maintenance,
}

enum MaintenanceTask {
  antialgaeTreatment,
  prefilteCleaning,
  filterCleaning,
  poolCleaning,
  phMinusTankControl,
  phMinusTankReplacement,
  other,
}
