import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:machine_task_m1/features/notification_screen/domain/usecases/get_notifications_usecase.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_bloc.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_event.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/bloc/notification_state.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/notification_fixtures.dart';

class MockGetNotificationsUseCase extends Mock implements GetNotificationsUseCase {}

void main() {
  late MockGetNotificationsUseCase mockGetNotificationsUseCase;

  setUp(() {
    mockGetNotificationsUseCase = MockGetNotificationsUseCase();
  });

  group('[Unit Testing] NotificationBloc State Management Tests', () {
    test('initial state should be NotificationInitial', () {
      final bloc = NotificationBloc(getNotificationsUseCase: mockGetNotificationsUseCase);
      expect(bloc.state, equals(NotificationInitial()));
    });

    blocTest<NotificationBloc, NotificationState>(
      'emits [NotificationLoading, NotificationLoaded] when GetNotificationsEvent is added and data fetch is successful',
      build: () {
        when(() => mockGetNotificationsUseCase.call())
            .thenAnswer((_) async => NotificationFixtures.sampleNotificationEntities);
        return NotificationBloc(getNotificationsUseCase: mockGetNotificationsUseCase);
      },
      act: (bloc) => bloc.add(GetNotificationsEvent()),
      expect: () => [
        NotificationLoading(),
        NotificationLoaded(NotificationFixtures.sampleNotificationEntities),
      ],
      verify: (_) {
        verify(() => mockGetNotificationsUseCase.call()).called(1);
      },
    );

    blocTest<NotificationBloc, NotificationState>(
      'emits [NotificationLoading, NotificationError] when GetNotificationsEvent fails',
      build: () {
        when(() => mockGetNotificationsUseCase.call())
            .thenThrow(Exception('Failed to load notifications from server'));
        return NotificationBloc(getNotificationsUseCase: mockGetNotificationsUseCase);
      },
      act: (bloc) => bloc.add(GetNotificationsEvent()),
      expect: () => [
        NotificationLoading(),
        isA<NotificationError>(),
      ],
      verify: (_) {
        verify(() => mockGetNotificationsUseCase.call()).called(1);
      },
    );
  });
}
