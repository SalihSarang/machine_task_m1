import 'package:flutter/material.dart';

class NotificationImageMapper {
  static Widget build(String apiImageName, {double size = 10}) {
    String finalImageName = apiImageName.toLowerCase().trim();

    if (finalImageName == 'promotion_notify.png') {
      finalImageName = 'promotion_nootify.png';
    } else if (finalImageName == 'support_personnel.png') {
      finalImageName = 'support_peersonnel.png';
    }

    return Image.asset(
      'assets/notification_icons/$finalImageName',
      width: size,
      height: size,
      fit: BoxFit.contain,

      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Colors.amber,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.notifications, color: Colors.white, size: 20),
        );
      },
    );
  }
}
