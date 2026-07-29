import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machine_task_m1/features/notification_screen/domain/usecases/get_notifications_usecase.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_event.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotificationsUseCase getNotificationsUseCase;

  NotificationBloc({required this.getNotificationsUseCase})
    : super(NotificationInitial()) {
    on<GetNotificationsEvent>(_onGetNotifications);
  }

  Future<void> _onGetNotifications(
    GetNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());
    try {
      final notifications = await getNotificationsUseCase();
      emit(NotificationLoaded(notifications));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }
}
