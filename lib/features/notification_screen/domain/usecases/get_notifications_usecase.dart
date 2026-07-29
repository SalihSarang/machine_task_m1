import 'package:machine_task_m1/features/notification_screen/domain/entities/notification_entity.dart';
import 'package:machine_task_m1/features/notification_screen/domain/repositories/notification_repository.dart';

class GetNotificationsUseCase {
  final NotificationRepository repository;

  GetNotificationsUseCase(this.repository);

  Future<List<NotificationEntity>> call() async {
    return await repository.getNotifications();
  }
}
