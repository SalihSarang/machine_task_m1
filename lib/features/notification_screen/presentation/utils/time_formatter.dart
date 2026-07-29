class TimeFormatter {
  static String formatTime(String timestampStr) {
    try {
      final DateTime timestamp = DateTime.parse(timestampStr);
      final DateTime now = DateTime.now();
      final Duration difference = now.difference(timestamp);

      if (difference.inMinutes < 60) {
        return '${difference.inMinutes} mins ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours} hours ago';
      } else if (difference.inDays < 7) {
        return '${difference.inDays} days ago';
      } else {
        return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
      }
    } catch (e) {
      return timestampStr;
    }
  }
}
