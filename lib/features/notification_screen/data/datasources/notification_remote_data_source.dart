import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:machine_task_m1/features/notification_screen/data/models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final http.Client client;

  NotificationRemoteDataSourceImpl({required this.client});

  @override
  Future<List<NotificationModel>> getNotifications() async {
    final response = await client.get(
      Uri.parse(
        'https://raw.githubusercontent.com/shabeersha/test-api/main/test-notifications.json',
      ),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedJson = json.decode(response.body);
      final List<dynamic> list = decodedJson['data'] ?? [];
      return list.map((item) => NotificationModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load notifications from server');
    }
  }
}
