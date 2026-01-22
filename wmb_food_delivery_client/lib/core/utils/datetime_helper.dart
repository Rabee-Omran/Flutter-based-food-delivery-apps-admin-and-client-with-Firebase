import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeHelper {
  DateTimeHelper._();

  /// Format date with time (12-hour format with AM/PM)
  /// Example: "Dec 30, 2024 • 03:45 PM" (English) or "٣٠ ديسمبر، ٢٠٢٤ • ٠٣:٤٥ م" (Arabic)
  static String formatDateWithTime(BuildContext context, DateTime dateTime) {
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('MMM dd, yyyy', locale);
    final timeFormat = DateFormat('hh:mm a', locale); // 12-hour with AM/PM
    return '${dateFormat.format(dateTime)} • ${timeFormat.format(dateTime)}';
  }

  /// Format date only
  /// Example: "Dec 30, 2024" (English) or "٣٠ ديسمبر، ٢٠٢٤" (Arabic)
  static String formatDate(BuildContext context, DateTime dateTime) {
    final locale = Localizations.localeOf(context).toString();
    return DateFormat('MMM dd, yyyy', locale).format(dateTime);
  }

  /// Format time only (12-hour format with AM/PM)
  /// Example: "03:45 PM" (English) or "٠٣:٤٥ م" (Arabic)
  static String formatTime(BuildContext context, DateTime dateTime) {
    final locale = Localizations.localeOf(context).toString();
    return DateFormat('hh:mm a', locale).format(dateTime);
  }

  /// Format date and time on separate lines
  /// Example: "Dec 30, 2024\n03:45 PM"
  static String formatDateTimeSeparate(
    BuildContext context,
    DateTime dateTime,
  ) {
    return '${formatDate(context, dateTime)}\n${formatTime(context, dateTime)}';
  }

  /// Format short date with time
  /// Example: "Dec 30 • 03:45 PM" (English) or "٣٠ ديسمبر • ٠٣:٤٥ م" (Arabic)
  static String formatShortDateWithTime(
    BuildContext context,
    DateTime dateTime,
  ) {
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('MMM dd', locale);
    final timeFormat = DateFormat('hh:mm a', locale);
    return '${dateFormat.format(dateTime)} • ${timeFormat.format(dateTime)}';
  }

  /// Format full date and time
  /// Example: "December 30, 2024 at 03:45 PM" (English) or "٣٠ ديسمبر، ٢٠٢٤ في ٠٣:٤٥ م" (Arabic)
  static String formatFullDateTime(BuildContext context, DateTime dateTime) {
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('MMMM dd, yyyy', locale);
    final timeFormat = DateFormat('hh:mm a', locale);
    return '${dateFormat.format(dateTime)} at ${timeFormat.format(dateTime)}';
  }

  /// Format relative time with AM/PM
  /// Example: "Today at 03:45 PM", "Yesterday at 10:30 AM", "Dec 30 at 02:15 PM"
  static String formatRelativeDateTime(
    BuildContext context,
    DateTime dateTime,
  ) {
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCheck = DateTime(dateTime.year, dateTime.month, dateTime.day);

    final timeFormat = DateFormat('hh:mm a', locale);
    final time = timeFormat.format(dateTime);

    if (dateToCheck == today) {
      return 'Today at $time';
    } else if (dateToCheck == yesterday) {
      return 'Yesterday at $time';
    } else {
      final dateFormat = DateFormat('MMM dd', locale);
      return '${dateFormat.format(dateTime)} at $time';
    }
  }
}
