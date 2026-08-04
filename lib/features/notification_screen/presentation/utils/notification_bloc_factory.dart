import 'package:http/http.dart' as http;
import 'package:machine_task_m1/core/env.dart';
import 'package:machine_task_m1/features/notification_screen/data/datasources/notification_remote_data_source.dart';
import 'package:machine_task_m1/features/notification_screen/data/repositories/notification_repository_impl.dart';
import 'package:machine_task_m1/features/notification_screen/domain/usecases/get_notifications_usecase.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_bloc.dart';

class NotificationBlocFactory {
  static NotificationBloc create() {
    return NotificationBloc(
      getNotificationsUseCase: GetNotificationsUseCase(
        NotificationRepositoryImpl(
          remoteDataSource: NotificationRemoteDataSourceImpl(
            client: http.Client(),
            baseUrl: Env.baseUrl,
          ),
        ),
      ),
    );
  }
}

