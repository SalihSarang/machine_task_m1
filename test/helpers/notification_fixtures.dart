// ─────────────────────────────────────────────────────────────────────────────
// Test Fixtures
//
// Central source of truth for all test data used across the test suite.
// Keeps tests DRY and avoids duplicated magic strings.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:machine_task_m1/features/notification_screen/data/models/notification_model.dart';
import 'package:machine_task_m1/features/notification_screen/domain/entities/notification_entity.dart';

abstract final class NotificationFixtures {
  // ── URL Constant ─────────────────────────────────────────────────────────────

  static const String kBaseUrl =
      'https://raw.githubusercontent.com/shabeersha/test-api/main/test-notifications.json';

  // ── Raw JSON ────────────────────────────────────────────────────────────────

  static const Map<String, dynamic> sampleNotificationJson = {
    'image': 'assets/notification_icons/order_placed.svg',
    'title': 'Order Placed Successfully!',
    'body': 'Your order #12345 has been placed.',
    'timestamp': '2026-07-29T10:00:00Z',
  };

  static const String sampleApiResponseJson = '''
{
  "data": [
    {
      "image": "assets/notification_icons/order_placed.svg",
      "title": "Order Placed Successfully!",
      "body": "Your order #12345 has been placed.",
      "timestamp": "2026-07-29T10:00:00Z"
    }
  ]
}
''';

  static const String malformedJson = '{invalid_json: true';

  // ── Models ──────────────────────────────────────────────────────────────────

  static final NotificationModel sampleNotificationModel = NotificationModel(
    image: 'assets/notification_icons/order_placed.svg',
    title: 'Order Placed Successfully!',
    body: 'Your order #12345 has been placed.',
    timestamp: '2026-07-29T10:00:00Z',
  );

  // ── Entities ────────────────────────────────────────────────────────────────

  static final List<NotificationEntity> sampleNotificationEntities = [
    NotificationEntity(
      image: 'assets/notification_icons/order_placed.svg',
      title: 'Order Placed Successfully!',
      body: 'Your order #12345 has been placed.',
      timestamp: '2026-07-29T10:00:00Z',
    ),
  ];
}
