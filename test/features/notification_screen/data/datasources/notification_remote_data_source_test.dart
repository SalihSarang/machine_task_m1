// ─────────────────────────────────────────────────────────────────────────────
// [Unit Testing] NotificationRemoteDataSource — API HTTP Status Code Tests
//
// Verifies correct behavior of the remote data source for all critical HTTP
// status codes, malformed JSON payloads, and network-level failures.
//
// Strategy:
//   - MockHttpClient (mocktail) intercepts all HTTP calls — no real network.
//   - baseUrl is injected directly; no dotenv dependency in tests.
//   - Each test follows the Arrange → Act → Assert (AAA) pattern.
// ─────────────────────────────────────────────────────────────────────────────

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:machine_task_m1/features/notification_screen/data/datasources/notification_remote_data_source.dart';
import 'package:machine_task_m1/features/notification_screen/data/models/notification_model.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/notification_fixtures.dart';

// ─── Mock ─────────────────────────────────────────────────────────────────────

class MockHttpClient extends Mock implements http.Client {}

// ─── Helpers ──────────────────────────────────────────────────────────────────

/// Returns a matcher that asserts a [ServerException] with [statusCode].
Matcher _throwsServerException(int statusCode) => throwsA(
  isA<ServerException>().having((e) => e.statusCode, 'statusCode', statusCode),
);

// ─── Test Suite ───────────────────────────────────────────────────────────────

void main() {
  late NotificationRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUpAll(() {
    registerFallbackValue(Uri.parse(NotificationFixtures.kBaseUrl));
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = NotificationRemoteDataSourceImpl(
      client: mockHttpClient,
      baseUrl: NotificationFixtures.kBaseUrl,
    );
  });

  tearDown(() => reset(mockHttpClient));

  group('[Unit Testing] NotificationRemoteDataSource — API HTTP Status Code Tests', () {
    // ── 2xx Success ───────────────────────────────────────────────────────────

    group('Success Responses', () {
      test('200 OK — should return a parsed List<NotificationModel>', () async {
        // Arrange
        when(() => mockHttpClient.get(any())).thenAnswer(
          (_) async =>
              http.Response(NotificationFixtures.sampleApiResponseJson, 200),
        );

        // Act
        final result = await dataSource.getNotifications();

        // Assert
        expect(result, isA<List<NotificationModel>>());
        expect(result.length, 1);
        expect(result.first.title, 'Order Placed Successfully!');
        verify(
          () => mockHttpClient.get(Uri.parse(NotificationFixtures.kBaseUrl)),
        ).called(1);
        verifyNoMoreInteractions(mockHttpClient);
      });
    });

    // ── 4xx Client Errors ─────────────────────────────────────────────────────

    group('Client Error Responses', () {
      test('400 Bad Request — should throw ServerException(400)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Bad Request', 400));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          throwsA(
            isA<ServerException>()
                .having((e) => e.statusCode, 'statusCode', 400)
                .having((e) => e.message, 'message', contains('Bad Request')),
          ),
        );
      });

      test('401 Unauthorized — should throw ServerException(401)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Unauthorized', 401));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          throwsA(
            isA<ServerException>()
                .having((e) => e.statusCode, 'statusCode', 401)
                .having((e) => e.message, 'message', contains('Unauthorized')),
          ),
        );
      });

      test('403 Forbidden — should throw ServerException(403)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Forbidden', 403));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          throwsA(
            isA<ServerException>()
                .having((e) => e.statusCode, 'statusCode', 403)
                .having((e) => e.message, 'message', contains('Forbidden')),
          ),
        );
      });

      test('404 Not Found — should throw ServerException(404)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Not Found', 404));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          throwsA(
            isA<ServerException>()
                .having((e) => e.statusCode, 'statusCode', 404)
                .having((e) => e.message, 'message', contains('Not Found')),
          ),
        );
      });

      test('408 Request Timeout — should throw ServerException(408)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Request Timeout', 408));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          _throwsServerException(408),
        );
      });

      test(
        '429 Too Many Requests — should throw ServerException(429)',
        () async {
          // Arrange
          when(
            () => mockHttpClient.get(any()),
          ).thenAnswer((_) async => http.Response('Too Many Requests', 429));

          // Act & Assert
          expect(
            () => dataSource.getNotifications(),
            _throwsServerException(429),
          );
        },
      );
    });

    // ── 5xx Server Errors ─────────────────────────────────────────────────────

    group('Server Error Responses', () {
      test(
        '500 Internal Server Error — should throw ServerException(500)',
        () async {
          // Arrange
          when(() => mockHttpClient.get(any())).thenAnswer(
            (_) async => http.Response('Internal Server Error', 500),
          );

          // Act & Assert
          expect(
            () => dataSource.getNotifications(),
            throwsA(
              isA<ServerException>()
                  .having((e) => e.statusCode, 'statusCode', 500)
                  .having(
                    (e) => e.message,
                    'message',
                    contains('Internal Server Error'),
                  ),
            ),
          );
        },
      );

      test('502 Bad Gateway — should throw ServerException(502)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Bad Gateway', 502));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          _throwsServerException(502),
        );
      });

      test(
        '503 Service Unavailable — should throw ServerException(503)',
        () async {
          // Arrange
          when(
            () => mockHttpClient.get(any()),
          ).thenAnswer((_) async => http.Response('Service Unavailable', 503));

          // Act & Assert
          expect(
            () => dataSource.getNotifications(),
            _throwsServerException(503),
          );
        },
      );

      test('504 Gateway Timeout — should throw ServerException(504)', () async {
        // Arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response('Gateway Timeout', 504));

        // Act & Assert
        expect(
          () => dataSource.getNotifications(),
          _throwsServerException(504),
        );
      });
    });

    // ── Edge Cases ────────────────────────────────────────────────────────────

    group('Edge Cases', () {
      test(
        'Malformed JSON — should throw ServerException when body cannot be decoded',
        () async {
          // Arrange
          when(() => mockHttpClient.get(any())).thenAnswer(
            (_) async => http.Response(NotificationFixtures.malformedJson, 200),
          );

          // Act & Assert
          expect(
            () => dataSource.getNotifications(),
            throwsA(isA<ServerException>()),
          );
        },
      );

      test(
        'SocketException — should throw NetworkException when there is no internet',
        () async {
          // Arrange
          when(
            () => mockHttpClient.get(any()),
          ).thenThrow(const SocketException('No internet connection'));

          // Act & Assert
          expect(
            () => dataSource.getNotifications(),
            throwsA(
              isA<NetworkException>().having(
                (e) => e.message,
                'message',
                contains('No internet'),
              ),
            ),
          );
        },
      );
    });
  });
}
