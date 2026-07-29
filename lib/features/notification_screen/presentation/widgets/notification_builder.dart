import 'package:flutter/material.dart';
import 'package:machine_task_m1/features/notification_screen/domain/entities/notification_entity.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/utils/time_formatter.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/widgets/notification_card.dart';

class NotificationBuilder extends StatelessWidget {
  final List<NotificationEntity> notifications;

  const NotificationBuilder({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final item = notifications[index];

        return NotificationCard(
          title: item.title,
          description: item.body,
          time: TimeFormatter.formatTime(item.timestamp),
          imageUrl: item.image,
        );
      },
    );
  }
}
