enum NotificationType {
  lowPh,
  tanicaTerminata,
  cloricoParaAlto,
  cloricoParaBasso,
  interventoInRitardo,
}

enum NotificationPriority { urgente, normale }

class AppNotification {
  final String id;
  final NotificationType type;
  final String title;
  final String message;
  final DateTime timestamp;
  final NotificationPriority priority;
  final bool isRead;
  final bool isActive;
  final String? relatedScheduledTaskId; // ID del ScheduledTask se collegato
  final String? relatedRecordId; // ID dell'InterventionRecord se collegato

  AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.priority,
    this.isRead = false,
    this.isActive = true,
    this.relatedScheduledTaskId,
    this.relatedRecordId,
  });

  // Crea una copia con campi opzionali modificati
  AppNotification copyWith({
    String? id,
    NotificationType? type,
    String? title,
    String? message,
    DateTime? timestamp,
    NotificationPriority? priority,
    bool? isRead,
    bool? isActive,
    String? relatedScheduledTaskId,
    String? relatedRecordId,
  }) {
    return AppNotification(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      priority: priority ?? this.priority,
      isRead: isRead ?? this.isRead,
      isActive: isActive ?? this.isActive,
      relatedScheduledTaskId:
          relatedScheduledTaskId ?? this.relatedScheduledTaskId,
      relatedRecordId: relatedRecordId ?? this.relatedRecordId,
    );
  }
}
