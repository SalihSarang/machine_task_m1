import 'package:machine_task_m1/features/notification_screen/data/datasources/notification_remote_data_source.dart';
import 'package:machine_task_m1/features/notification_screen/domain/entities/notification_entity.dart';
import 'package:machine_task_m1/features/notification_screen/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    try {
      final remoteNotifications = await remoteDataSource.getNotifications();
      return remoteNotifications;
    } catch (e) {
      throw Exception('Failed to load notifications: $e');
    }
  }
}
