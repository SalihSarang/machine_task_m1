import 'package:flutter/material.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/utils/notification_image_mapper.dart';

class NotificationCard extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final String imageUrl;

  const NotificationCard({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEAEAEA), width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Mapped icon widget
          NotificationImageMapper.build(imageUrl, size: 30),

          const SizedBox(width: 14),

          /// Text Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,

                    color: Color(0xFF3F3F3F),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF474747),

                    fontWeight: .w500,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF727272),
                    fontWeight: .w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
