import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_bloc.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_event.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/utils/notification_bloc_factory.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/widgets/custom_appbar.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/widgets/notification_body.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NotificationBloc>(
      create: (context) =>
          NotificationBlocFactory.create()..add(const GetNotificationsEvent()),

      child: const Scaffold(appBar: CustomAppbar(), body: NotificationBody()),
    );
  }
}
