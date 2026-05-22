import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:MARN/core/localization/locale_keys.dart';

class DateFormatter {
  static String format(DateTime dateTime) {
    final now = DateTime.now();
    final localDate = dateTime.toLocal();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(
      localDate.year,
      localDate.month,
      localDate.day,
    );
    final difference = today.difference(messageDate).inDays;
    final time = DateFormat('h:mm a').format(localDate);
    if (difference < 0) {
      if (now.year == localDate.year) {
        return DateFormat('d MMMM').format(localDate);
      }

      return DateFormat('d MMMM yyyy').format(localDate);
    }
    if (difference == 0) {
      return time;
    }
    if (difference == 1) {
      return LocaleKeys.commonYesterdayTime.tr(args: [time]);
    }
    if (difference < 7) {
      final dayName = DateFormat('EEEE').format(localDate);
      return "$dayName $time";
    }
    if (now.year == localDate.year) {
      final date = DateFormat('d MMM').format(localDate);
      return "$date $time";
    }
    final fullDate = DateFormat('d MMM yyyy').format(localDate);
    return "$fullDate $time";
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
