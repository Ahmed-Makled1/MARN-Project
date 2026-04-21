import 'package:intl/intl.dart';

class ChatDateFormatter {
  static String format(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCheck = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (dateToCheck == today) {
      return DateFormat('hh:mm a').format(dateTime.toLocal());
    } else if (dateToCheck == yesterday) {
      return "Yesterday";
    } else if (now.year == dateTime.year) {
      return DateFormat('d MMM').format(dateTime.toLocal());
    } else {
      return DateFormat('d/M/yyyy').format(dateTime.toLocal());
    }
  }

  static String formatString(String dateString) {
    if (dateString.isEmpty) return "";
    try {
      DateTime dateTime = DateTime.parse(dateString);
      if (!dateTime.isUtc &&
          !dateString.contains('Z') &&
          !dateString.contains('+')) {
        dateTime = DateTime.parse("${dateString}Z");
      }
      return format(dateTime);
    } catch (e) {
      return dateString;
    }
  }
}
