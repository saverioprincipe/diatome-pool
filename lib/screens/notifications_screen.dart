import 'package:flutter/material.dart';
import '../models/app_notification.dart';
import '../models/intervention_record.dart';
import '../screens/intervention_record_detail_screen.dart';
import '../screens/scheduled_task_detail_screen.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/notification_card.dart';

class NotificationsScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;

  const NotificationsScreen({super.key, this.onBackToHome});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late PoolAppState _state;

  @override
  void initState() {
    super.initState();
    _state = PoolAppState();
    _state.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _handleNotificationTap(AppNotification notification) {
    // Mark as read
    _state.markNotificationAsRead(notification.id);

    // Navigate if related to a task or record
    if (notification.relatedScheduledTaskId != null) {
      final task = _state.getScheduledTaskById(
        notification.relatedScheduledTaskId!,
      );
      if (task != null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ScheduledTaskDetailScreen(scheduledTaskId: task.id),
          ),
        );
      }
    } else if (notification.relatedRecordId != null) {
      // Find the record by ID from intervention history
      final record =
          _state.interventionHistory.firstWhere(
                (r) => r.id == notification.relatedRecordId,
                orElse: () => null as dynamic,
              )
              as InterventionRecord?;

      if (record != null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                InterventionRecordDetailScreen(record: record),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeNotifications = _state.getActiveNotifications();
    final resolvedNotifications = _state.getResolvedNotifications();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          widget.onBackToHome?.call();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => widget.onBackToHome?.call(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.border,
                            width: 0.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.navy.withValues(alpha: 0.03),
                              blurRadius: 6,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: AppColors.navy,
                          size: 20,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Notifiche',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: AppColors.navy,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          'Avvisi che richiedono attenzione',
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Content
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child:
                      activeNotifications.isEmpty &&
                          resolvedNotifications.isEmpty
                      ? _buildEmptyState()
                      : ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          children: [
                            // Active notifications
                            if (activeNotifications.isNotEmpty) ...[
                              Text(
                                'Da risolvere',
                                style: TextStyle(
                                  color: AppColors.navy,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ...activeNotifications.map((notification) {
                                return NotificationCard(
                                  notification: notification,
                                  onTap: () =>
                                      _handleNotificationTap(notification),
                                  onDismiss: () {
                                    _state.closeNotification(notification.id);
                                  },
                                );
                              }),
                              const SizedBox(height: 20),
                            ],

                            // Resolved notifications
                            if (resolvedNotifications.isNotEmpty) ...[
                              Text(
                                'Risolte',
                                style: TextStyle(
                                  color: AppColors.navy,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ...resolvedNotifications.map((notification) {
                                return Opacity(
                                  opacity: 0.6,
                                  child: NotificationCard(
                                    notification: notification,
                                    onTap: () =>
                                        _handleNotificationTap(notification),
                                    onDismiss: () {},
                                  ),
                                );
                              }),
                              const SizedBox(height: 20),
                            ],
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.softBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.blue,
              size: 30,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Nessun avviso',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.navy,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Tutto è sotto controllo.',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
