import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../extensions/localization_extension.dart';

class TimeUtils {
  static String getBookingDay(BuildContext context, DateTime date) {
    final today = DateUtils.dateOnly(DateTime.now());
    final bookingDate = DateUtils.dateOnly(date);

    if (bookingDate == today) {
      return context.l10n.today;
    }

    if (bookingDate == today.subtract(const Duration(days: 1))) {
      return context.l10n.yesterday;
    }

    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formatDateTime(BuildContext context, DateTime time) {
  final locale = Localizations.localeOf(context).languageCode;

  final formattedTime = DateFormat('h:mm a', 'en').format(time);

  if (locale == 'ar') {
    return formattedTime.replaceAll('AM', 'ص').replaceAll('PM', 'م');
  }

  return formattedTime;
}

static String formatTime(BuildContext context, String time) {
  final parsedTime = DateFormat('HH:mm').parse(time);
  return formatDateTime(context, parsedTime);
}
  
  static String formatTime12Hours(String time) {
  final parsedTime = DateFormat('HH:mm').parse(time);
  return DateFormat('h:mm a').format(parsedTime);
}
}
