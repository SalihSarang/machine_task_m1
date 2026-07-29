import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_bloc.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_state.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/widgets/notification_builder.dart';

class NotificationBody extends StatelessWidget {
  const NotificationBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationBloc, NotificationState>(
      builder: (context, state) {
        if (state is NotificationLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF29D177)),
          );
        } else if (state is NotificationLoaded) {
          final notificationsList = state.notifications;
          if (notificationsList.isEmpty) {
            return const Center(child: Text('No notifications found'));
          }

          return NotificationBuilder(notifications: notificationsList);
        } else if (state is NotificationError) {
          return Center(child: Text('Error: ${state.message}'));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
