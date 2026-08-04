// ─────────────────────────────────────────────────────────────────────────────
// [Unit Testing] NotificationModel — Data Mapping Tests
//
// Verifies that NotificationModel correctly serializes and deserializes
// JSON payloads, and that it extends NotificationEntity (domain contract).
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter_test/flutter_test.dart';
import 'package:machine_task_m1/features/notification_screen/data/models/notification_model.dart';
import 'package:machine_task_m1/features/notification_screen/domain/entities/notification_entity.dart';

import '../../../../helpers/notification_fixtures.dart';

void main() {
  group('[Unit Testing] NotificationModel — Data Mapping Tests', () {
    // ── fromJson ──────────────────────────────────────────────────────────────

    group('fromJson', () {
      test(
        'given valid JSON map, should return a NotificationModel with correct fields',
        () {
          // Act
          final result = NotificationModel.fromJson(
            NotificationFixtures.sampleNotificationJson,
          );

          // Assert — type contract
          expect(result, isA<NotificationModel>());
          expect(result, isA<NotificationEntity>());

          // Assert — field mapping
          expect(result.image, NotificationFixtures.sampleNotificationModel.image);
          expect(result.title, NotificationFixtures.sampleNotificationModel.title);
          expect(result.body, NotificationFixtures.sampleNotificationModel.body);
          expect(result.timestamp, NotificationFixtures.sampleNotificationModel.timestamp);
        },
      );
    });

    // ── toJson ────────────────────────────────────────────────────────────────

    group('toJson', () {
      test(
        'given a NotificationModel instance, should return a JSON map equal to the original',
        () {
          // Act
          final result = NotificationFixtures.sampleNotificationModel.toJson();

          // Assert
          expect(result, equals(NotificationFixtures.sampleNotificationJson));
        },
      );
    });
  });
}
