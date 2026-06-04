import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static final _today = DateFormat('HH:mm');
  static final _weekday = DateFormat('EEE');
  static final _thisYear = DateFormat('d MMM');
  static final _full = DateFormat('d.M.yy');
  static final _separator = DateFormat('d MMMM');
  static final _separatorWithYear = DateFormat('d MMMM yyyy');
  static final _messageTime = DateFormat('HH:mm');

  static String chatListTime(DateTime when, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final start = DateTime(n.year, n.month, n.day);
    final whenDay = DateTime(when.year, when.month, when.day);

    if (whenDay == start) return _today.format(when);
    final diff = start.difference(whenDay).inDays;
    if (diff < 7) return _weekday.format(when);
    if (when.year == n.year) return _thisYear.format(when);
    return _full.format(when);
  }

  static String messageTime(DateTime when) => _messageTime.format(when);

  static String dateSeparator(DateTime when, {DateTime? now}) {
    final n = now ?? DateTime.now();
    if (when.year == n.year) return _separator.format(when);
    return _separatorWithYear.format(when);
  }

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
