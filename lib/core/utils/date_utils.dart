import 'package:intl/intl.dart';

import '../constants/app_strings.dart';

/// Date helpers. Named `AppDateUtils` to avoid clashing with Flutter's
/// `DateUtils`.
abstract final class AppDateUtils {
  static final DateFormat _storage = DateFormat('yyyy-MM-dd');
  static final DateFormat _long = DateFormat('EEEE, d MMMM');
  static final DateFormat _medium = DateFormat('EEE, d MMM yyyy');
  static final DateFormat _weekday = DateFormat('E');
  static final DateFormat _dayMonth = DateFormat('d MMM');

  /// Strips the time component.
  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Today at midnight.
  static DateTime today() => dateOnly(DateTime.now());

  /// `yyyy-MM-dd` — the format used in the database.
  static String toStorage(DateTime date) => _storage.format(date);

  /// Parses a `yyyy-MM-dd` value.
  static DateTime fromStorage(String value) => _storage.parseStrict(value);

  /// e.g. "Monday, 7 December".
  static String formatLong(DateTime date) => _long.format(date);

  /// e.g. "Mon, 7 Dec 2026".
  static String formatMedium(DateTime date) => _medium.format(date);

  /// e.g. "Mon".
  static String formatWeekday(DateTime date) => _weekday.format(date);

  /// e.g. "7 Dec".
  static String formatDayMonth(DateTime date) => _dayMonth.format(date);

  /// "Today", "Yesterday" or a medium date.
  static String relativeLabel(DateTime date, {DateTime? now}) {
    final reference = dateOnly(now ?? DateTime.now());
    final difference = reference.difference(dateOnly(date)).inDays;
    if (difference == 0) return AppStrings.today;
    if (difference == 1) return AppStrings.yesterday;
    return formatMedium(date);
  }

  /// True when both dates fall on the same calendar day.
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// The [count] days ending at [end] (inclusive), oldest first.
  static List<DateTime> lastDays(int count, {DateTime? end}) {
    final last = dateOnly(end ?? DateTime.now());
    return List.generate(
      count,
      (i) => DateTime(last.year, last.month, last.day - (count - 1 - i)),
    );
  }

  /// Greeting that matches the time of day.
  static String greeting({DateTime? now}) {
    final hour = (now ?? DateTime.now()).hour;
    if (hour < 12) return AppStrings.goodMorning;
    if (hour < 17) return AppStrings.goodAfternoon;
    return AppStrings.goodEvening;
  }
}
