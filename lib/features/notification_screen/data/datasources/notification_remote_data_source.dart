import 'dart:convert';
import 'dart:isolate';
import 'package:http/http.dart' as http;
import 'package:machine_task_m1/core/env.dart';
import 'package:machine_task_m1/features/notification_screen/data/models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final http.Client client;

  NotificationRemoteDataSourceImpl({required this.client});

  static List<NotificationModel> _parseNotifications(String responseBody) {
    final Map<String, dynamic> decodedJson = json.decode(responseBody);
    final List<dynamic> list = decodedJson['data'] ?? [];
    return list.map((item) => NotificationModel.fromJson(item)).toList();
  }

  @override
  Future<List<NotificationModel>> getNotifications() async {
    final response = await client.get(Uri.parse(Env.baseUrl));

    if (response.statusCode == 200) {
      return await Isolate.run(() => _parseNotifications(response.body));
    } else {
      throw Exception('Failed to load notifications from server');
    }
  }
}
