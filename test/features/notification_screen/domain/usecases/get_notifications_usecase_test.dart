// ─────────────────────────────────────────────────────────────────────────────
// [Unit Testing] GetNotificationsUseCase — Domain Layer Tests
//
// Verifies that the use case correctly delegates to the repository and
// propagates both successful results and exceptions as expected.
//
// Strategy:
//   - MockNotificationRepository (mocktail) replaces the real repository.
//   - verifyNoMoreInteractions ensures no unexpected repository calls occur.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter_test/flutter_test.dart';
import 'package:machine_task_m1/features/notification_screen/domain/repositories/notification_repository.dart';
import 'package:machine_task_m1/features/notification_screen/domain/usecases/get_notifications_usecase.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/notification_fixtures.dart';

// ─── Mock ─────────────────────────────────────────────────────────────────────

class MockNotificationRepository extends Mock implements NotificationRepository {}

// ─── Test Suite ───────────────────────────────────────────────────────────────

void main() {
  late GetNotificationsUseCase useCase;
  late MockNotificationRepository mockRepository;

  setUp(() {
    mockRepository = MockNotificationRepository();
    useCase = GetNotificationsUseCase(mockRepository);
  });

  tearDown(() => reset(mockRepository));

  group('[Unit Testing] GetNotificationsUseCase — Domain Layer Tests', () {
    // ── Success ───────────────────────────────────────────────────────────────

    group('Success', () {
      test(
        'given repository returns data, should return a list of NotificationEntity',
        () async {
          // Arrange
          when(() => mockRepository.getNotifications()).thenAnswer(
            (_) async => NotificationFixtures.sampleNotificationEntities,
          );

          // Act
          final result = await useCase();

          // Assert
          expect(result, equals(NotificationFixtures.sampleNotificationEntities));
          verify(() => mockRepository.getNotifications()).called(1);
          verifyNoMoreInteractions(mockRepository);
        },
      );
    });

    // ── Failure ───────────────────────────────────────────────────────────────

    group('Failure', () {
      test(
        'given repository throws an Exception, should rethrow the same Exception',
        () async {
          // Arrange
          final tException = Exception('Network Connection Error');
          when(() => mockRepository.getNotifications()).thenThrow(tException);

          // Act & Assert
          expect(() => useCase(), throwsA(equals(tException)));
          verify(() => mockRepository.getNotifications()).called(1);
          verifyNoMoreInteractions(mockRepository);
        },
      );
    });
  });
}
