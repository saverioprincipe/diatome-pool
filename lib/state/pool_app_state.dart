import 'package:flutter/material.dart';
import '../models/intervention_record.dart';

class PoolAppState extends ChangeNotifier {
  static final PoolAppState _instance = PoolAppState._internal();

  factory PoolAppState() {
    return _instance;
  }

  PoolAppState._internal();

  // Current pool status
  double _currentPh = 7.4;
  double _currentChlorine = 1.8;
  int _currentSalt = 3400;
  DateTime? _lastUpdateTime;

  // History
  final List<InterventionRecord> _interventionHistory = [];

  // Getters
  double get currentPh => _currentPh;
  double get currentChlorine => _currentChlorine;
  int get currentSalt => _currentSalt;
  DateTime? get lastUpdateTime => _lastUpdateTime;
  List<InterventionRecord> get interventionHistory => List.unmodifiable(_interventionHistory);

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
}
