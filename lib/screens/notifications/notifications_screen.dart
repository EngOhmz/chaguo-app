import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {
              // Mark all as read
            },
            child: const Text('Mark all as read'),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _getMockNotifications().length,
        itemBuilder: (context, index) {
          final notification = _getMockNotifications()[index];
          return _NotificationCard(notification: notification);
        },
      ),
    );
  }

  List<_Notification> _getMockNotifications() {
    return [
      _Notification(
        id: '1',
        title: 'New School Interest',
        message: 'Elite Academy has expressed interest in Emma Johnson',
        type: NotificationType.schoolInterest,
        time: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
      ),
      _Notification(
        id: '2',
        title: 'Profile Verified',
        message: 'Your school account has been verified',
        type: NotificationType.verification,
        time: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
      _Notification(
        id: '3',
        title: 'Assessment Complete',
        message: 'Talent assessment for Emma Johnson is now available',
        type: NotificationType.assessment,
        time: DateTime.now().subtract(const Duration(days: 2)),
        isRead: true,
      ),
    ];
  }
}

class _NotificationCard extends StatelessWidget {
  final _Notification notification;

  const _NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color iconColor;

    switch (notification.type) {
      case NotificationType.schoolInterest:
        icon = Icons.favorite;
        iconColor = AppTheme.secondaryColor;
        break;
      case NotificationType.verification:
        icon = Icons.verified;
        iconColor = AppTheme.verifiedColor;
        break;
      case NotificationType.assessment:
        icon = Icons.assessment;
        iconColor = AppTheme.accentColor;
        break;
      case NotificationType.commission:
        icon = Icons.attach_money;
        iconColor = AppTheme.primaryColor;
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: notification.isRead ? null : AppTheme.primaryColor.withValues(alpha: 0.05),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        title: Text(
          notification.title,
          style: TextStyle(
            fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(notification.message),
            const SizedBox(height: 4),
            Text(
              _formatTime(notification.time),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        trailing: notification.isRead
            ? null
            : Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
        onTap: () {
          // Handle notification tap
        },
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }
}

class _Notification {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime time;
  final bool isRead;

  _Notification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.time,
    this.isRead = false,
  });
}

enum NotificationType {
  schoolInterest,
  verification,
  assessment,
  commission,
}

