import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:http/http.dart' as http;
import 'package:machine_task_m1/features/notification_screen/data/models/notification_model.dart';

//  Custom Exceptions

/// Thrown when the server responds with a non-success HTTP status code.
class ServerException implements Exception {
  final String message;
  final int statusCode;

  const ServerException({required this.message, required this.statusCode});

  @override
  String toString() => 'ServerException($statusCode): $message';
}

/// Thrown when there is no internet connectivity or a socket failure.
class NetworkException implements Exception {
  final String message;

  const NetworkException({required this.message});

  @override
  String toString() => 'NetworkException: $message';
}

// Abstract Contract

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
}

// Implementation

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  const NotificationRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
  });

  /// static function — safe to pass into [Isolate.run].
  /// Must NOT capture `this` or any non-sendable object.
  static List<NotificationModel> _parseNotifications(String responseBody) {
    try {
      final Map<String, dynamic> decoded =
          json.decode(responseBody) as Map<String, dynamic>;
      final List<dynamic> list = decoded['data'] as List<dynamic>? ?? [];
      return list
          .map(
            (item) => NotificationModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } on FormatException {
      throw const ServerException(
        message: 'Invalid JSON format received from server.',
        statusCode: 200,
      );
    }
  }

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await client.get(Uri.parse(baseUrl));

      switch (response.statusCode) {
        //  Success
        case 200:
        case 201:
          // Offload JSON decoding to a background Isolate so the UI thread stays free.
          return Isolate.run(() => _parseNotifications(response.body));

        // Client Errors
        case 400:
          throw const ServerException(
            message: 'Bad Request — invalid parameters sent to server.',
            statusCode: 400,
          );

        case 401:
          throw const ServerException(
            message:
                'Unauthorized — authentication credentials are missing or invalid.',
            statusCode: 401,
          );

        case 403:
          throw const ServerException(
            message:
                'Forbidden — you do not have permission to access this resource.',
            statusCode: 403,
          );

        case 404:
          throw const ServerException(
            message:
                'Not Found — the notification endpoint could not be found.',
            statusCode: 404,
          );

        case 408:
          throw const ServerException(
            message:
                'Request Timeout — the server did not receive a complete request in time.',
            statusCode: 408,
          );

        case 429:
          throw const ServerException(
            message:
                'Too Many Requests — rate limit exceeded. Please slow down.',
            statusCode: 429,
          );

        // ── Server Errors ──────────────────────────────────────────────────────
        case 500:
          throw const ServerException(
            message:
                'Internal Server Error — something went wrong on the server.',
            statusCode: 500,
          );

        case 502:
          throw const ServerException(
            message:
                'Bad Gateway — the server received an invalid response from upstream.',
            statusCode: 502,
          );

        case 503:
          throw const ServerException(
            message:
                'Service Unavailable — the server is temporarily unable to handle the request.',
            statusCode: 503,
          );

        case 504:
          throw const ServerException(
            message:
                'Gateway Timeout — the server did not receive a timely response from upstream.',
            statusCode: 504,
          );

        // Catch-all
        default:
          throw ServerException(
            message: 'Unexpected HTTP error.',
            statusCode: response.statusCode,
          );
      }
    } on SocketException {
      throw const NetworkException(
        message:
            'No internet connection. Please check your network and try again.',
      );
    } on http.ClientException catch (e) {
      throw NetworkException(message: 'HTTP Client error: ${e.message}');
    } on FormatException {
      throw const ServerException(
        message: 'Invalid JSON format received from server.',
        statusCode: 200,
      );
    }
  }
}
