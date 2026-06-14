import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:MARN/core/localization/locale_keys.dart';

class DateFormatter {
  // Helper to convert Arabic-Indic digits to English digits
  static String arabicToEnglish(String input) {
    const arabicNumbers = '٠١٢٣٤٥٦٧٨٩';
    const englishNumbers = '0123456789';
    var result = input;
    for (int i = 0; i < arabicNumbers.length; i++) {
      result = result.replaceAll(arabicNumbers[i], englishNumbers[i]);
    }
    return result;
  }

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
    String result;
    if (difference < 0) {
      if (now.year == localDate.year) {
        result = DateFormat('d MMMM').format(localDate);
      } else {
        result = DateFormat('d MMMM yyyy').format(localDate);
      }
    } else if (difference == 0) {
      result = time;
    } else if (difference == 1) {
      result = LocaleKeys.commonYesterdayTime.tr(args: [time]);
    } else if (difference < 7) {
      final dayName = DateFormat('EEEE').format(localDate);
      result = "$dayName $time";
    } else if (now.year == localDate.year) {
      final date = DateFormat('d MMM').format(localDate);
      result = "$date $time";
    } else {
      final fullDate = DateFormat('d MMM yyyy').format(localDate);
      result = "$fullDate $time";
    }
    // Convert any Arabic-Indic digits to English digits while keeping localized month/day names.
    return arabicToEnglish(result);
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
      final formatted = format(dateTime);
      return arabicToEnglish(formatted);
    } catch (e) {
      return arabicToEnglish(dateString);
    }
  }
}
